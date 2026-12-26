<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/logo/tactile-horizontal-on-dark.svg">
  <img src="docs/logo/tactile-horizontal.svg" alt="Tactile" width="420">
</picture>

**A coding agent that runs on your computer, with your own API keys.**

It shows you every change before it touches a file, and it stops when it reaches your spend limit.

Windows · macOS · Linux

<a href="docs/images/tactile.mp4"><img src="docs/images/tactile-video.webp" alt="Tactile video: ask for a page, check the change, preview it, set a spend limit" width="900"></a>

<sub>Click the video to watch it with sound.</sub>

[Install](#install) · [First steps](#first-steps) · [What it can do](#what-it-can-do) · [Your data](#your-data-and-keys) · [Build it](#build-the-apps)

<img src="docs/images/review.png" alt="Tactile showing a proposed change with Approve and Reject buttons" width="900">

</div>

## Install

### Download the app

No Python needed. Get the file for your computer from the [latest release](https://github.com/kjvgk/tactile-agent/releases/latest).

| System | File | How to open it |
|---|---|---|
| Windows 10 and 11 | `Tactile.exe` | Double-click it |
| Mac with Apple silicon | `Tactile-macOS-AppleSilicon.zip` | Unzip it and drag Tactile into Applications |
| Mac with Intel | `Tactile-macOS-Intel.zip` | Unzip it and drag Tactile into Applications |
| Linux (x64) | `Tactile-Linux-x64.tar.gz` | `tar xzf Tactile-Linux-x64.tar.gz && ./tactile` |

The apps are not signed, so your system may warn you the first time:

- **Windows:** choose **More info**, then **Run anyway**.
- **macOS:** try to open it once, then go to **System Settings > Privacy & Security** and choose **Open Anyway**.

To add shortcuts and a `tactile` command, open **Tools > Install** in the app.

### Or install with one line (Windows)

Open PowerShell and run:

```powershell
irm https://raw.githubusercontent.com/kjvgk/tactile-agent/main/install.ps1 | iex
```

This adds Start menu and desktop shortcuts and a `tactile` command. It needs no admin rights. If Python is missing, it installs it with winget.

### Or run it from source

You need Python 3.9 or newer. There are no packages to install.

```bash
git clone https://github.com/kjvgk/tactile-agent.git
cd tactile-agent
python3 tactile.py
```

On Windows, double-click `run.bat` instead. To install from this folder, run `python3 tactile.py --install`.

Tactile opens in its own Edge or Chrome window. Without either, it opens in your default browser.

## First steps

1. Open **Settings > Agents & API** and add an agent: pick a provider, paste your API key, choose a model.
2. Choose **Open folder** and pick a project.
3. Set a limit in **Settings > Spend limit**.
4. Ask for something. Type `/` for commands or `@` to mention a file.

**Providers:** Anthropic, OpenAI, Google Gemini, DeepSeek, OpenRouter, local models through Ollama, and any service that speaks the OpenAI format.

## What it can do

### Check every change

Agents propose edits. You see the diff, then approve or reject it. `/rewind` takes you back to an earlier message.

### See it right away

Preview web pages, documents, sheets, PDFs and images next to the conversation.

<img src="docs/images/preview.png" alt="A finished web page open in the preview" width="820">

### Type / and pick a job

<img src="docs/images/commands.png" alt="The command menu" width="820">

| Command | What it does |
|---|---|
| `/plan` | Think it through first, change nothing |
| `/goal` | Keep working until a goal is met and checked |
| `/review` | Look for bugs in your uncommitted changes |
| `/debug` | Find the root cause, then fix it |
| `/test` | Write tests and run them |
| `/commit` | Stage everything and write a commit message |
| `/handoff` | Pass the task to another agent with a summary |
| `/help` | All commands and shortcuts |

Make your own: save `.tactile/commands/name.md` in a project and it becomes `/name`.

### Set a limit

See what you spend per day and per model. When the limit is reached, agents stop until you raise it. Costs are worked out from the prices in Settings, so keep those up to date.

<img src="docs/images/spending.png" alt="The spending page with a limit" width="820">

### And more

- **Several agents at once**, each with its own key, model and task
- **Permissions:** read only, workspace, or full access behind a password
- **Guardrails:** rules for what agents may never do, must ask about, or may always do
- **Skills:** instructions in Markdown files that agents follow
- **MCP servers** to connect other tools
- **Automations** for long jobs that run without a window
- **Worktrees** to try an idea in a separate copy of the project
- **Backups** of a project to a USB stick or any folder
- **GitHub:** run workflows, read logs and send failures to an agent
- **Editor and terminal** built in, with light and dark themes

<img src="docs/images/light.png" alt="Tactile in the light theme" width="820">

*The project, agent name and spending figures in these pictures are examples.*

### Shortcuts

| Keys | Action |
|---|---|
| `Enter` | Send, or queue while the agent works |
| `Ctrl+Enter` | Tell the agent something mid-task |
| `Esc` | Stop the agent or close a window |
| `Ctrl+K` | Search tasks, files and commands |
| `Ctrl+J` | Terminal |
| `Ctrl+E` | Editor |
| `Ctrl+Shift+N` | New task |

On a Mac, use `Cmd` in place of `Ctrl`.

## Your data and keys

Tactile has no server of its own. The app listens only on your computer (`127.0.0.1`), and your prompts and code go straight to the provider you choose.

Everything is kept in the `.tactile` folder in your home folder:

| Path | Contents |
|---|---|
| `config.json` | Settings, agents, **API keys and GitHub sign-in** |
| `sessions/` | Your tasks |
| `skills/` | Your skills |
| `commands/` | Your own slash commands |

> [!WARNING]
> API keys are stored in `config.json` as plain text. Do not share that file or commit it.

To keep this folder somewhere else, set the `TACTILE_HOME` environment variable.

## Command line

| Command | What it does |
|---|---|
| `tactile` | Open the app |
| `tactile --background` | Run without a window |
| `tactile --no-browser` | Run the server only |
| `tactile --install` | Install for this user (Windows and Linux app, or from source) |
| `tactile --uninstall` | Remove the installed copy and keep your data |

From source, write `python3 tactile.py` in place of `tactile`.

## Project layout

```text
tactile-agent/
├── tactile.py              The app: server, agents, tools, installer
├── ui/index.html           The whole interface, in one file
├── install.ps1             One-line installer for Windows
├── run.bat                 Double-click starter for Windows
├── packaging/
│   ├── tactile.spec        Build recipe for all three systems
│   ├── smoke_test.py       Checks that a finished build starts
│   └── icon.svg, tactile.ico, tactile.icns
├── docs/
│   ├── images/             Pictures used on this page
│   ├── logo/               Logo files and usage guide
│   └── GITHUB_SETUP.md     Repository settings and releases
└── .github/workflows/
    └── build.yml           Builds the apps for every release
```

## Build the apps

Each system builds its own app, so a Mac app has to be built on a Mac. GitHub does all of them for you: open **Actions > Build apps > Run workflow**, or push a version tag to make a release.

```bash
git tag v2.0.0
git push origin v2.0.0
```

To build on your own computer:

```bash
python3 -m pip install pyinstaller
python3 -m PyInstaller --noconfirm packaging/tactile.spec
```

The app appears in `dist/`.

## Known limits

- The macOS app is new. Its build is only checked automatically. If it does not reopen right after you close its window, wait about two minutes and try again.
- Linux builds need a desktop with Chrome, Chromium or Edge for the separate window.

<div align="center">
<br>
<img src="docs/images/opening.gif" alt="The Tactile opening animation: pins push up the logo" width="560">
</div>
