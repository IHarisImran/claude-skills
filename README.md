# Claude Skills

Claude Skills is a collection of skills for Claude Code. Each skill gives Claude a clear process for one kind of task, from the first check to the final result.

## Table of Contents

- [How it works](#how-it-works)
- [Installation](#installation)
  - [Claude Code](#claude-code)
  - [Claude Desktop](#claude-desktop)
  - [Manual](#manual)
- [Usage](#usage)
- [What's Inside](#whats-inside)
- [Philosophy](#philosophy)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [Updating](#updating)
- [License](#license)

## How it works

A skill is a folder with instructions, and sometimes scripts, that Claude loads when your request matches it. You describe what you need in your own words, and Claude follows the matching skill.

Skills are independent. Install only the ones you want.

To learn more, see the [Claude Code skills documentation](https://code.claude.com/docs/en/skills).

## Installation

Choose one method. The examples use `windows-pc-cleanup`; replace it with the name of the skill you want.

### Claude Code

- Register the marketplace:

  ```text
  /plugin marketplace add IHarisImran/claude-skills
  ```

- Install the skill:

  ```text
  /plugin install windows-pc-cleanup@iharisimran-skills
  ```

### Claude Desktop

This method needs no commands. It requires the [Claude desktop app](https://claude.com/download) and a plan that includes the Code tab (Pro, Max, Ultra, Team or Enterprise).

1. In the sidebar, click **Customize** or **Plugins**. If you see a **Plugins** tab, open it.
2. Click **Add** > **Add marketplace**, then choose to add from a repository.
3. Enter `IHarisImran/claude-skills` and confirm.
4. Find `windows-pc-cleanup` in the list and click **Add**.
5. Open the **Code** tab, select the first entry under **Local**, and choose a folder to work in. An empty folder is fine.

### Manual

Clone the repository and copy the skill into your personal skills folder:

```powershell
git clone https://github.com/IHarisImran/claude-skills.git
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse claude-skills\skills\windows-pc-cleanup "$HOME\.claude\skills\"
```

## Usage

Describe the task:

```text
My PC is slow and the C drive is full. Help me clean it up.
```

Or run a skill by name:

- Installed through Claude Code or Claude Desktop: `/windows-pc-cleanup:windows-pc-cleanup`
- Installed manually: `/windows-pc-cleanup`

## What's Inside

**Windows**

- **[windows-pc-cleanup](skills/windows-pc-cleanup/README.md)** - Guided cleanup that frees disk space, removes unwanted apps and trims startup

## Philosophy

- **Ask before acting** - Skills that change or delete something ask for approval first
- **Measure, don't assume** - Check the result of each change and report failures plainly
- **Plain language** - Explain each step so that anyone can follow it
- **Respect privacy** - Leave passwords, keys and personal documents alone

## Troubleshooting

- **The skill does not appear:** start a new session, or run `/reload-skills` in Claude Code.
- **Add marketplace is missing or refused in Claude Desktop:** on a Team or Enterprise plan, an owner controls which marketplaces you can add.
- **Uploading the GitHub ZIP fails with "SKILL.md file must be in the top-level folder":** that ZIP holds the whole repository. Add the repository as shown in [Claude Desktop](#claude-desktop), or extract it and compress only the `skills/windows-pc-cleanup` folder.
- **Something else:** [open an issue](https://github.com/IHarisImran/claude-skills/issues).

## Contributing

1. Fork the repository
2. Create a branch for your work
3. Follow [CONTRIBUTING.md](CONTRIBUTING.md) to add or change a skill
4. Submit a pull request

## Updating

- **Claude Code:** run `/plugin`, open the **Marketplaces** tab, select `iharisimran-skills` and choose **Update marketplace**. You can turn on auto-update in the same menu.
- **Claude Desktop:** on the plugins page, select **Check for updates** for the marketplace.
- **Manual:** run `git pull` in the cloned repository, then copy the skill folder again.

## License

MIT License. See [LICENSE](LICENSE) for details.
