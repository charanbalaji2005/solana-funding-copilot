# Terminal AI Agent Framework Setup & User Guide

This is a terminal-based AI Agent Framework inspired by Claude Code Skills, built in Python 3.12+ (compatible with Python 3.13).

It loads agent personas, commands, frameworks, and rules defined in Markdown files with YAML frontmatter, compiles the context dynamically, and executes interactive chat or single-shot command workflows using your configured LLM API.

---

## 🛠️ Requirements & Installation

1. Make sure Python 3.12+ is installed.
2. Install the required Python packages:
   ```bash
   pip install -r requirements.txt
   ```

---

## ⚙️ Configuration (`.env`)

API keys and defaults are managed in the `.env` file at the root.

```ini
# Active Provider: 'gemini', 'groq', 'openrouter', or 'ollama'
ACTIVE_PROVIDER=groq

# API Keys
GROQ_API_KEY=gsk_your_groq_key_here
GEMINI_API_KEY=your_gemini_key_here
OPENROUTER_API_KEY=your_openrouter_key_here

# Default Model Selection
GROQ_MODEL=llama-3.3-70b-versatile
GEMINI_MODEL=gemini-1.5-flash
OPENROUTER_MODEL=meta-llama/llama-3.3-70b-instruct
OLLAMA_MODEL=llama3

# Local Ollama Host
OLLAMA_HOST=http://localhost:11434
```

---

## 🚀 Running the Framework

### 1. Interactive Chat Shell Mode
To launch the interactive terminal shell, run:
```bash
python run.py
```
* **Autocomplete**: Type `/` and press `Tab` to see a dropdown of loaded skill commands (e.g. `/startup-assessment`, `/funding-score`, etc.).
* **Slash Commands**:
  - `/help`: Print the help menu.
  - `/clear`: Clear the screen.
  - `/history`: Print the conversation logs for the current session.
  - `/config`: Print configuration settings.
  - `/exit`: Exit the agent session.

### 2. Single-shot Command Mode
You can execute a command directly from your native terminal:
```bash
python run.py /funding-score
```
or
```bash
python run.py /startup-assessment
```
This mode bypasses interactive shell initialization, compiles the system prompt, queries the API, outputs the formatted response, and immediately returns.

---

## 🤖 Dynamic Prompt Compilation & Tools

1. **System Prompts**: The prompt builder analyzes the command you run, loads target agent instructions, scans for rules or frameworks referenced in the markdown content, and appends them dynamically.
2. **Context Scanning**: Reads `.claude/context/*.md` automatically and appends them to the context.
3. **Write/Read Tools**: The framework intercepts standard XML tags:
   - `<WRITE_FILE path="path">content</WRITE_FILE>`: The agent will automatically write file contents to your local workspace, printing a log notice.
   - `<READ_FILE path="path"/>`: The agent reads local file content and updates its internal chat history.
