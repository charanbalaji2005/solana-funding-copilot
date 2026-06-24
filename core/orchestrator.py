import os
import re
import yaml
from typing import Any
from config.settings import settings
from core.skill_loader import SkillManifest
from core.prompt_builder import PromptBuilder
from providers.factory import get_provider
from memory.database import db_manager

class Orchestrator:
    def __init__(self, manifest: SkillManifest, session_id: str = "default_session", root_dir: str = "."):
        self.manifest = manifest
        self.session_id = session_id
        self.root_dir = os.path.abspath(root_dir)
        self.prompt_builder = PromptBuilder(manifest, root_dir)
        self.provider = get_provider()
        self.active_agent = "system"

    async def initialize(self) -> None:
        """Initializes the session and memory databases."""
        await db_manager.init_db()
        await db_manager.create_session_if_not_exists(self.session_id)

    async def get_active_agent_instructions(self) -> str:
        """Returns the instructions of the current active agent persona."""
        agent = self.manifest.agents.get(self.active_agent)
        return agent.instructions if agent else "You are a helpful assistant."

    def _execute_tools(self, response: str) -> tuple[str, list[dict[str, str]]]:
        """Parses LLM response for XML/markdown tools and executes them.
        
        Supported tools:
        - <WRITE_FILE path="path/to/file">content</WRITE_FILE>
        - <READ_FILE path="path/to/file"/>
        """
        tool_results = []
        clean_response = response
        
        # 1. Parse WRITE_FILE
        write_pattern = r"<WRITE_FILE\s+path=\"([^\"]+)\"\s*>(.*?)</WRITE_FILE>"
        matches = re.finditer(write_pattern, response, re.DOTALL)
        for match in matches:
            rel_path = match.group(1)
            content = match.group(2).strip()
            
            # Resolve absolute path safely
            abs_path = os.path.abspath(os.path.join(self.root_dir, rel_path))
            if not abs_path.startswith(self.root_dir):
                tool_results.append({
                    "tool": f"write_file:{rel_path}",
                    "status": "error",
                    "output": "Permission Denied: Cannot write outside project root."
                })
                continue
                
            try:
                os.makedirs(os.path.dirname(abs_path), exist_ok=True)
                with open(abs_path, "w", encoding="utf-8") as f:
                    f.write(content)
                tool_results.append({
                    "tool": f"write_file:{rel_path}",
                    "status": "success",
                    "output": f"Successfully wrote file to {rel_path}"
                })
            except Exception as e:
                tool_results.append({
                    "tool": f"write_file:{rel_path}",
                    "status": "error",
                    "output": f"Failed to write file: {e}"
                })

        # 2. Parse READ_FILE
        read_pattern = r"<READ_FILE\s+path=\"([^\"]+)\"\s*/>"
        matches = re.finditer(read_pattern, response)
        for match in matches:
            rel_path = match.group(1)
            abs_path = os.path.abspath(os.path.join(self.root_dir, rel_path))
            if not abs_path.startswith(self.root_dir):
                tool_results.append({
                    "tool": f"read_file:{rel_path}",
                    "status": "error",
                    "output": "Permission Denied: Cannot read outside project root."
                })
                continue

            if not os.path.exists(abs_path):
                tool_results.append({
                    "tool": f"read_file:{rel_path}",
                    "status": "error",
                    "output": f"File not found: {rel_path}"
                })
                continue

            try:
                with open(abs_path, "r", encoding="utf-8") as f:
                    file_content = f.read()
                tool_results.append({
                    "tool": f"read_file:{rel_path}",
                    "status": "success",
                    "output": file_content
                })
            except Exception as e:
                tool_results.append({
                    "tool": f"read_file:{rel_path}",
                    "status": "error",
                    "output": f"Failed to read file: {e}"
                })

        # Clean the response body of execution tags for cleaner display to user
        clean_response = re.sub(write_pattern, "", clean_response, flags=re.DOTALL)
        clean_response = re.sub(read_pattern, "", clean_response)
        
        return clean_response.strip(), tool_results

    async def execute_command(self, command_trigger: str) -> str:
        """Runs a loaded slash command workflow, setting up system instructions and seeding context."""
        command = self.manifest.commands.get(command_trigger)
        if not command:
            raise ValueError(f"Unknown command: {command_trigger}")

        # Set active agent
        if command.agent:
            self.active_agent = command.agent
        else:
            self.active_agent = "system"

        # Build initial system and user prompts
        system_prompt = await self.prompt_builder.compile_system_prompt(
            agent_name=self.active_agent,
            command_trigger=command_trigger
        )
        
        user_prompt = await self.prompt_builder.compile_initial_user_prompt(
            session_id=self.session_id,
            command_trigger=command_trigger
        )

        # Append messages to memory history
        await db_manager.add_message(self.session_id, "system", f"Executed command {command_trigger}", self.active_agent)
        await db_manager.add_message(self.session_id, "user", user_prompt, self.active_agent)

        # Query provider
        messages = [{"role": "user", "content": user_prompt}]
        response = await self.provider.generate_response(system_prompt, messages)
        
        # Execute any tools embedded in response
        clean_text, tools = self._execute_tools(response)
        await db_manager.add_message(self.session_id, "assistant", response, self.active_agent)
        
        # Log tool execution events to database
        for tool in tools:
            event_log = f"Tool Execution [{tool['tool']}]: Status={tool['status']}. Response: {tool['output']}"
            await db_manager.add_message(self.session_id, "system", event_log, self.active_agent)

        return clean_text

    async def process_user_chat(self, user_input: str) -> str:
        """Processes a standard conversation user input message."""
        # Get message history
        history = await db_manager.get_messages(self.session_id)
        
        # Convert history format
        formatted_messages = []
        for msg in history:
            # Skip system logs to avoid clogging LLM context history
            if msg["sender"] in ["user", "assistant"]:
                formatted_messages.append({
                    "role": msg["sender"],
                    "content": msg["content"]
                })

        # Add current user message
        formatted_messages.append({"role": "user", "content": user_input})
        await db_manager.add_message(self.session_id, "user", user_input, self.active_agent)

        # Build system prompt
        system_prompt = await self.prompt_builder.compile_system_prompt(self.active_agent)

        # Query provider
        response = await self.provider.generate_response(system_prompt, formatted_messages)

        # Execute tools
        clean_text, tools = self._execute_tools(response)
        await db_manager.add_message(self.session_id, "assistant", response, self.active_agent)

        # Log tool runs
        for tool in tools:
            event_log = f"Tool Execution [{tool['tool']}]: Status={tool['status']}. Response: {tool['output']}"
            await db_manager.add_message(self.session_id, "system", event_log, self.active_agent)

        return clean_text
