import os
import re
import yaml
from typing import Any
from pydantic import BaseModel, Field

class AgentModel(BaseModel):
    name: str
    description: str = ""
    model: str | None = None
    color: str | None = None
    instructions: str = ""  # The body of the markdown file

class CommandModel(BaseModel):
    command: str
    description: str = ""
    agent: str = ""
    content: str = ""  # The body of the markdown file

class FrameworkModel(BaseModel):
    name: str
    content: str = ""

class RuleModel(BaseModel):
    name: str
    content: str = ""

class SkillManifest(BaseModel):
    name: str
    description: str = ""
    version: str = "1.0.0"
    user_invocable: bool = True
    content: str = ""
    agents: dict[str, AgentModel] = Field(default_factory=dict)
    commands: dict[str, CommandModel] = Field(default_factory=dict)
    frameworks: dict[str, FrameworkModel] = Field(default_factory=dict)
    rules: dict[str, RuleModel] = Field(default_factory=dict)

class SkillLoader:
    def __init__(self, root_dir: str = "."):
        self.root_dir = os.path.abspath(root_dir)

    def _parse_frontmatter(self, file_path: str) -> tuple[dict[str, Any], str]:
        """Reads a file and splits it into YAML frontmatter and Markdown content."""
        if not os.path.exists(file_path):
            return {}, ""

        with open(file_path, "r", encoding="utf-8") as f:
            content = f.read()

        # Regex to parse frontmatter: matches top block enclosed by ---
        match = re.match(r"^---\r?\n(.*?)\r?\n---\r?\n(.*)$", content, re.DOTALL)
        if match:
            frontmatter_str = match.group(1)
            body = match.group(2)
            try:
                frontmatter = yaml.safe_load(frontmatter_str) or {}
                return frontmatter, body.strip()
            except yaml.YAMLError:
                return {}, content.strip()
        else:
            return {}, content.strip()

    def load_skill(self) -> SkillManifest:
        """Loads and compiles all markdown files into a unified SkillManifest."""
        agents = {}
        commands = {}
        frameworks = {}
        rules = {}
        manifest_data = {
            "name": "default-skill",
            "description": "Default loaded skill",
            "version": "1.0.0",
            "user_invocable": True
        }
        manifest_body = ""

        # Determine if 'skill' or 'skills' folder exists
        skill_dir = os.path.join(self.root_dir, "skill")
        if not os.path.exists(skill_dir):
            skill_dir = os.path.join(self.root_dir, "skills")

        # 1. Load main SKILL.md manifest
        if os.path.exists(skill_dir):
            skill_manifest_path = os.path.join(skill_dir, "SKILL.md")
            if os.path.exists(skill_manifest_path):
                frontmatter, body = self._parse_frontmatter(skill_manifest_path)
                manifest_data.update(frontmatter)
                manifest_body = body

        # 2. Load Agents from agents/ directory
        agents_dir = os.path.join(self.root_dir, "agents")
        if os.path.exists(agents_dir):
            for filename in os.listdir(agents_dir):
                if filename.endswith(".md"):
                    file_path = os.path.join(agents_dir, filename)
                    frontmatter, body = self._parse_frontmatter(file_path)
                    # Use filename without ext as fallback name
                    agent_name = frontmatter.get("name", os.path.splitext(filename)[0])
                    agents[agent_name] = AgentModel(
                        name=agent_name,
                        description=frontmatter.get("description", ""),
                        model=frontmatter.get("model"),
                        color=frontmatter.get("color"),
                        instructions=body
                    )

        # 3. Load Commands from commands/ directory
        commands_dir = os.path.join(self.root_dir, "commands")
        if os.path.exists(commands_dir):
            for filename in os.listdir(commands_dir):
                if filename.endswith(".md"):
                    file_path = os.path.join(commands_dir, filename)
                    frontmatter, body = self._parse_frontmatter(file_path)
                    # Normalize command name (e.g. startup-assessment or /startup-assessment)
                    cmd_trigger = frontmatter.get("command") or os.path.splitext(filename)[0]
                    if not cmd_trigger.startswith("/"):
                        cmd_trigger = f"/{cmd_trigger}"
                    commands[cmd_trigger] = CommandModel(
                        command=cmd_trigger,
                        description=frontmatter.get("description", ""),
                        agent=frontmatter.get("agent", ""),
                        content=body
                    )

        # 4. Load Frameworks from frameworks/ directory
        frameworks_dir = os.path.join(self.root_dir, "frameworks")
        if os.path.exists(frameworks_dir):
            for filename in os.listdir(frameworks_dir):
                if filename.endswith(".md"):
                    file_path = os.path.join(frameworks_dir, filename)
                    # Frameworks usually don't have frontmatter, but let's parse just in case
                    frontmatter, body = self._parse_frontmatter(file_path)
                    name = os.path.splitext(filename)[0]
                    frameworks[name] = FrameworkModel(
                        name=name,
                        content=body if body else frontmatter.get("title", "")
                    )

        # 5. Load Rules from rules/ directory
        rules_dir = os.path.join(self.root_dir, "rules")
        if os.path.exists(rules_dir):
            for filename in os.listdir(rules_dir):
                if filename.endswith(".md"):
                    file_path = os.path.join(rules_dir, filename)
                    frontmatter, body = self._parse_frontmatter(file_path)
                    name = os.path.splitext(filename)[0]
                    rules[name] = RuleModel(
                        name=name,
                        content=body if body else frontmatter.get("title", "")
                    )

        return SkillManifest(
            name=manifest_data.get("name", "default-skill"),
            description=manifest_data.get("description", ""),
            version=manifest_data.get("version", "1.0.0"),
            user_invocable=manifest_data.get("user_invocable", True),
            content=manifest_body,
            agents=agents,
            commands=commands,
            frameworks=frameworks,
            rules=rules
        )
