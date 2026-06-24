import os
import sys
import asyncio
from prompt_toolkit import PromptSession
from prompt_toolkit.completion import WordCompleter
from prompt_toolkit.history import FileHistory
from rich.console import Console
from rich.markdown import Markdown
from rich.panel import Panel
from rich.status import Status
from rich.text import Text
from core.skill_loader import SkillLoader
from core.orchestrator import Orchestrator
from config.settings import settings

console = Console()

class AgentCLI:
    def __init__(self, root_dir: str = "."):
        self.root_dir = os.path.abspath(root_dir)
        self.loader = SkillLoader(self.root_dir)
        self.manifest = self.loader.load_skill()
        self.orchestrator = Orchestrator(self.manifest, root_dir=self.root_dir)
        
        # Build command autocomplete list
        # We include the standard slash commands + loaded commands from skills
        self.commands = [
            "/exit",
            "/clear",
            "/history",
            "/config",
            "/help"
        ]
        # Append commands from skill manifest (e.g. /startup-assessment)
        self.commands.extend(self.manifest.commands.keys())
        self.completer = WordCompleter(self.commands, ignore_case=True)
        
        self.history_path = os.path.join(self.root_dir, "logs", ".cli_history")
        os.makedirs(os.path.dirname(self.history_path), exist_ok=True)
        self.session = None

    def print_banner(self) -> None:
        """Displays a beautiful Rich CLI startup banner."""
        console.clear()
        banner_text = Text()
        banner_text.append("⚡ Terminal AI Agent Framework ⚡\n", style="bold yellow")
        banner_text.append(f"Loaded Skill: {self.manifest.name} (v{self.manifest.version})\n", style="cyan")
        banner_text.append(f"Provider: {settings.active_provider.upper()} | Model: ", style="dim")
        
        # Get active model name based on provider
        model_name = getattr(settings, f"{settings.active_provider}_model", "default")
        banner_text.append(model_name, style="green")

        panel = Panel(
            banner_text,
            title="[bold green]Welcome[/bold green]",
            subtitle="Type [bold cyan]/help[/bold cyan] or [bold cyan]/exit[/bold cyan]",
            border_style="bold blue"
        )
        console.print(panel)

    def print_help(self) -> None:
        """Prints help menu details."""
        help_text = """
### Available Shell Commands:
- `/help`         - Show this menu.
- `/clear`        - Clear the terminal screen.
- `/history`      - Print session message history.
- `/config`       - Display current configuration settings.
- `/exit`         - Quit the agent CLI.

### Loaded Skill Commands:
"""
        for trigger, cmd in self.manifest.commands.items():
            help_text += f"- `{trigger}` - {cmd.description} (Routes to `{cmd.agent}`)\n"

        console.print(Markdown(help_text))

    def print_config(self) -> None:
        """Displays current environment variables and configurations."""
        config_text = f"""
### Current Framework Configuration:
- **Active Provider**: `{settings.active_provider}`
- **Groq Model**: `{settings.groq_model}`
- **Gemini Model**: `{settings.gemini_model}`
- **OpenRouter Model**: `{settings.openrouter_model}`
- **Ollama Model**: `{settings.ollama_model}`
- **Ollama Host**: `{settings.ollama_host}`
- **Database Path**: `{settings.database_path}`
- **Log Level**: `{settings.log_level}`
"""
        console.print(Markdown(config_text))

    async def print_history(self) -> None:
        """Prints transaction log history of conversation."""
        from memory.database import db_manager
        messages = await db_manager.get_messages(self.orchestrator.session_id)
        if not messages:
            console.print("[dim]No messages in current session history.[/dim]")
            return

        console.print("\n### Session Message History:\n")
        for msg in messages:
            sender = msg["sender"].upper()
            agent = f" ({msg['agent']})" if msg['agent'] != 'system' else ""
            color = "green" if sender == "USER" else "blue" if sender == "ASSISTANT" else "yellow"
            
            console.print(f"[bold {color}]{sender}{agent}[/bold {color}] - [dim]{msg['timestamp']}[/dim]")
            # Render assistant text as markdown, others as text
            if sender == "ASSISTANT":
                console.print(Markdown(msg["content"]))
            else:
                console.print(msg["content"])
            console.print("-" * 40)

    async def run_interactive(self) -> None:
        """Launches the CLI loop to prompt for input and process agent messages."""
        await self.orchestrator.initialize()
        self.print_banner()
        self.session = PromptSession(
            history=FileHistory(self.history_path),
            completer=self.completer
        )

        while True:
            try:
                # Prompt user for input
                # Display active agent in prompt prefix
                agent_prefix = f"({self.orchestrator.active_agent}) " if self.orchestrator.active_agent != "system" else ""
                user_input = await self.session.prompt_async(f"agent {agent_prefix}> ")
                user_input = user_input.strip()

                if not user_input:
                    continue

                # Process slash commands
                if user_input.startswith("/"):
                    cmd_parts = user_input.split()
                    trigger = cmd_parts[0].lower()

                    if trigger == "/exit":
                        console.print("[bold red]Exiting framework. Goodbye![/bold red]")
                        break
                    elif trigger == "/clear":
                        console.clear()
                        continue
                    elif trigger == "/help":
                        self.print_help()
                        continue
                    elif trigger == "/config":
                        self.print_config()
                        continue
                    elif trigger == "/history":
                        await self.print_history()
                        continue
                    elif trigger in self.manifest.commands:
                        # Executing a loaded skill command
                        with console.status(f"[bold yellow]Executing command {trigger}...[/bold yellow]"):
                            try:
                                response = await self.orchestrator.execute_command(trigger)
                                console.print("\n")
                                console.print(Markdown(response))
                                console.print("\n")
                            except Exception as e:
                                console.print(f"[bold red]Execution error: {e}[/bold red]")
                        continue
                    else:
                        console.print(f"[bold red]Unknown command: {trigger}. Type /help for options.[/bold red]")
                        continue

                # Standard chat input
                with console.status("[bold blue]Agent is typing...[/bold blue]"):
                    try:
                        response = await self.orchestrator.process_user_chat(user_input)
                        console.print("\n")
                        console.print(Markdown(response))
                        console.print("\n")
                    except Exception as e:
                        console.print(f"[bold red]Error: {e}[/bold red]")

            except (KeyboardInterrupt, EOFError):
                console.print("\n[bold red]Session interrupted. Goodbye![/bold red]")
                break
            except Exception as e:
                console.print(f"[bold red]Fatal error in loop: {e}[/bold red]")
