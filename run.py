#!/usr/bin/env python
import os
import sys
import argparse
import asyncio
from dotenv import load_dotenv

# Load environment variables from .env
load_dotenv()

# Ensure current directory is in python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from core.cli import AgentCLI, console
from rich.markdown import Markdown

async def run_single_command(command_trigger: str) -> None:
    """Runs a single command directly and outputs response, then exits."""
    # Normalize slash prefix
    if not command_trigger.startswith("/"):
        command_trigger = f"/{command_trigger}"
        
    cli = AgentCLI()
    if command_trigger not in cli.manifest.commands:
        console.print(f"[bold red]Error: Command {command_trigger} not found in loaded skill commands.[/bold red]")
        console.print("Available commands are:")
        for trigger in cli.manifest.commands.keys():
            console.print(f"  {trigger}")
        sys.exit(1)

    console.print(f"[bold yellow]Running command: {command_trigger}...[/bold yellow]")
    await cli.orchestrator.initialize()
    
    try:
        response = await cli.orchestrator.execute_command(command_trigger)
        console.print("\n")
        console.print(Markdown(response))
        console.print("\n")
    except Exception as e:
        console.print(f"[bold red]Command failed with error: {e}[/bold red]")
        sys.exit(1)

def main() -> None:
    parser = argparse.ArgumentParser(description="Terminal AI Agent Framework inspired by Claude Code Skills.")
    parser.add_argument(
        "command", 
        nargs="?", 
        help="Run a specific skill command directly (e.g., /startup-assessment) and exit."
    )
    
    args = parser.parse_args()

    if args.command:
        # Run in single-command execution mode
        asyncio.run(run_single_command(args.command))
    else:
        # Launch interactive CLI
        cli = AgentCLI()
        asyncio.run(cli.run_interactive())

if __name__ == "__main__":
    main()
