# Claude Skills

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Practical skills for [Claude Code](https://code.claude.com/docs/en/overview). A skill is a folder of instructions and scripts that Claude loads when a task calls for it. [Learn more about skills](https://code.claude.com/docs/en/skills).

## Skills

| Skill | What it does | Platform |
| --- | --- | --- |
| [windows-pc-cleanup](skills/windows-pc-cleanup/README.md) | Frees disk space, removes unwanted apps and trims startup, asking before every change | Windows |

## Installation

Not a programmer? Use the [easy install](#easy-install-no-commands). Developers can skip to [As a plugin](#as-a-plugin) or [By hand](#by-hand).

### Easy install (no commands)

You need a Windows PC and a paid Claude plan (Pro, Max, Ultra, Team or Enterprise). The free plan does not include the Code tab, which this skill needs to work on your PC.

**1. Get the Claude app.** Download it from [claude.com/download](https://claude.com/download), install it and sign in.

**2. Download the skill.** Click [windows-pc-cleanup.zip](https://github.com/IHarisImran/claude-skills/raw/main/downloads/windows-pc-cleanup.zip). Keep it as a ZIP file; don't unpack it.

**3. Add the skill to Claude.** Look at the sidebar in the Claude app and follow the row that matches:

| You see | Do this |
| --- | --- |
| **Plugins** | Click **Plugins** > **Add** > **Upload plugin**, then choose the ZIP file |
| **Customize** | Click **Customize** > **Skills** > **+** > **Create skill** > **Upload a skill**, then choose the ZIP file |

**4. Open the Code tab.** Click **Code** at the top of the sidebar. Choose the first entry under **Local**, so that Claude works on your own PC. Then click the folder button next to it, choose **Open folder…** and pick an empty folder, such as a new one called `PC cleanup` in Documents.

**5. Ask for help.** Type this and press Enter:

> My PC is slow and the C drive is full. Help me clean it up.

Claude looks first, explains what it found and asks before it changes anything. Read each question before you say yes.

**If something doesn't work**

- **You can't add a skill:** open **Settings** > **Capabilities** and turn on **Code execution and file creation** (newer versions call it **Create and edit files**). On a work account, your administrator may need to allow it.
- **Claude doesn't use the skill:** start a new session in the Code tab and type `/windows-pc-cleanup`.

### As a plugin

Run these inside Claude Code. Add this repository once:

```text
/plugin marketplace add IHarisImran/claude-skills
```

Then install the skill you want:

```text
/plugin install windows-pc-cleanup@iharisimran-skills
```

### By hand

Clone the repository, then copy the skill's folder into your personal skills folder.

Windows (PowerShell):

```powershell
git clone https://github.com/IHarisImran/claude-skills.git
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse claude-skills\skills\windows-pc-cleanup "$HOME\.claude\skills\"
```

macOS or Linux, replacing `<skill-name>`:

```bash
git clone https://github.com/IHarisImran/claude-skills.git
mkdir -p ~/.claude/skills
cp -r claude-skills/skills/<skill-name> ~/.claude/skills/
```

If the skill does not show up, run `/reload-skills`.

## Usage

Describe the task and Claude picks the matching skill:

> My C drive is almost full. Help me clean up this PC.

You can also call a skill by name:

| Installed | Command |
| --- | --- |
| As a plugin | `/windows-pc-cleanup:windows-pc-cleanup` |
| Easy install or by hand | `/windows-pc-cleanup` |

## Repository layout

```text
.claude-plugin/marketplace.json   Plugin list used by Claude Code
skills/<skill-name>/
├── SKILL.md                      Instructions for Claude
├── README.md                     Guide for people
└── scripts/                      Helper scripts, if any
downloads/<skill-name>.zip        Ready-made file for the easy install
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to add or change a skill.

## License

[MIT](LICENSE)
