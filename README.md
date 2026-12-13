# Claude Skills

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Practical skills for [Claude Code](https://code.claude.com/docs/en/overview). A skill is a folder of instructions and scripts that Claude loads when a task calls for it. [Learn more about skills](https://code.claude.com/docs/en/skills).

## Skills

| Skill | What it does | Platform |
| --- | --- | --- |
| [windows-pc-cleanup](skills/windows-pc-cleanup/README.md) | Frees disk space, removes unwanted apps and trims startup, asking before every change | Windows |

## Installation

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
| By hand | `/windows-pc-cleanup` |

## Repository layout

```text
.claude-plugin/marketplace.json   Plugin list used by Claude Code
skills/<skill-name>/
├── SKILL.md                      Instructions for Claude
├── README.md                     Guide for people
└── scripts/                      Helper scripts, if any
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for how to add or change a skill.

## License

[MIT](LICENSE)
