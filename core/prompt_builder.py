import os
from typing import Any
from core.skill_loader import SkillManifest, CommandModel, AgentModel
from memory.database import db_manager

class PromptBuilder:
    def __init__(self, manifest: SkillManifest, root_dir: str = "."):
        self.manifest = manifest
        self.root_dir = os.path.abspath(root_dir)

    def _find_referenced_assets(self, text: str) -> tuple[list[str], list[str]]:
        """Scans instructions/content for references to rules and frameworks by filename."""
        referenced_rules = []
        referenced_frameworks = []
        
        # Scan rules
        for rule_name in self.manifest.rules.keys():
            # Check if name is mentioned in markdown, e.g. "scoring-rules" or "scoring-rules.md"
            if rule_name in text or f"{rule_name}.md" in text:
                referenced_rules.append(rule_name)

        # Scan frameworks
        for fw_name in self.manifest.frameworks.keys():
            if fw_name in text or f"{fw_name}.md" in text:
                referenced_frameworks.append(fw_name)
                
        return referenced_rules, referenced_frameworks

    def load_context_files(self) -> str:
        """Reads context files under .claude/context/ if they exist and formats them."""
        context_str = ""
        context_dir = os.path.join(self.root_dir, ".claude", "context")
        
        if os.path.exists(context_dir):
            for filename in os.listdir(context_dir):
                if filename.endswith(".md"):
                    file_path = os.path.join(context_dir, filename)
                    try:
                        with open(file_path, "r", encoding="utf-8") as f:
                            file_content = f.read()
                        context_str += f"\n<CONTEXT_FILE name=\"{filename}\">\n{file_content}\n</CONTEXT_FILE>\n"
                    except Exception as err:
                        context_str += f"\n<!-- Error reading context file {filename}: {err} -->\n"
        return context_str.strip()

    async def compile_system_prompt(self, agent_name: str, command_trigger: str | None = None) -> str:
        """Compiles a complete system prompt incorporating agent instructions, rules, and frameworks.
        
        Args:
            agent_name: Name of the active agent persona.
            command_trigger: The command trigger that initiated this (optional).
        """
        agent = self.manifest.agents.get(agent_name)
        if not agent:
            # Fallback if agent is not found
            agent = AgentModel(name=agent_name, instructions="You are a general assistant.")

        # Start with the core persona and instructions
        prompt_parts = [
            f"# Active Persona: {agent.name}\n",
            "## Persona Core Instructions",
            agent.instructions,
            ""
        ]

        # Determine rules and frameworks to include
        rules_to_include = set()
        frameworks_to_include = set()

        # If a command triggered this, check it for references
        if command_trigger:
            command = self.manifest.commands.get(command_trigger)
            if command:
                prompt_parts.append("## Command Execution Context")
                prompt_parts.append(f"Command executed: {command.command}")
                prompt_parts.append(command.content)
                prompt_parts.append("")
                
                cmd_rules, cmd_fws = self._find_referenced_assets(command.content)
                rules_to_include.update(cmd_rules)
                frameworks_to_include.update(cmd_fws)

        # Check agent instructions for references
        agent_rules, agent_fws = self._find_referenced_assets(agent.instructions)
        rules_to_include.update(agent_rules)
        frameworks_to_include.update(agent_fws)

        # Always include global/core rules and frameworks if not already included
        # For Solana Copilot, scoring-rules and startup-stage-rules are critical
        for default_rule in ["scoring-rules", "startup-stage-rules"]:
            if default_rule in self.manifest.rules:
                rules_to_include.add(default_rule)

        for default_fw in ["funding-readiness-framework", "startup-stage-framework"]:
            if default_fw in self.manifest.frameworks:
                frameworks_to_include.add(default_fw)

        # Append rules
        if rules_to_include:
            prompt_parts.append("## Reference Rules")
            prompt_parts.append("Adhere strictly to the following ecosystem rules:")
            for rule_name in sorted(rules_to_include):
                rule = self.manifest.rules[rule_name]
                prompt_parts.append(f"\n### RULE: {rule.name}")
                prompt_parts.append(rule.content)
            prompt_parts.append("")

        # Append frameworks
        if frameworks_to_include:
            prompt_parts.append("## Reference Frameworks")
            prompt_parts.append("Analyze and evaluate using these structural frameworks:")
            for fw_name in sorted(frameworks_to_include):
                fw = self.manifest.frameworks[fw_name]
                prompt_parts.append(f"\n### FRAMEWORK: {fw.name}")
                prompt_parts.append(fw.content)
            prompt_parts.append("")

        return "\n".join(prompt_parts)

    async def compile_initial_user_prompt(self, session_id: str, command_trigger: str | None = None) -> str:
        """Assembles context files and session variables to seed the initial agent prompt."""
        prompt_parts = []
        
        # Load local SQLite variables/state
        variables = await db_manager.get_all_variables(session_id)
        if variables:
            prompt_parts.append("<SESSION_VARIABLES>")
            for k, v in variables.items():
                prompt_parts.append(f"{k}: {v}")
            prompt_parts.append("</SESSION_VARIABLES>")
            
        # Load context files (idea.md, build.md, etc.)
        context_files_content = self.load_context_files()
        if context_files_content:
            prompt_parts.append("<LOCAL_CONTEXT>")
            prompt_parts.append(context_files_content)
            prompt_parts.append("</LOCAL_CONTEXT>")

        # Command initiation prefix
        if command_trigger:
            prompt_parts.append(f"Initiated command: {command_trigger}. Please execute the command workflow.")
        else:
            prompt_parts.append("Session started. Please run startup discovery or assist as requested.")

        return "\n".join(prompt_parts)
