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

1. On the [repository page](https://github.com/IHarisImran/claude-skills), click **Code** > **Download ZIP**.
2. Right-click the downloaded file, choose **Extract All**, and open the `skills` folder inside the extracted files.
3. Right-click the `windows-pc-cleanup` folder and choose **Compress to** > **ZIP File**. Some Windows versions show **Compress to ZIP file** instead.
4. In the Claude app, upload the ZIP file you just created. The menu depends on your app version:
   - **Plugins** > **Add** > **Upload plugin**
   - **Customize** > **Skills** > **+** > **Create skill** > **Upload a skill**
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

- Installed from the marketplace: `/windows-pc-cleanup:windows-pc-cleanup`
- Installed through Claude Desktop or manually: `/windows-pc-cleanup`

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
- **The upload option is missing in Claude Desktop:** turn on **Code execution and file creation** under **Settings** > **Capabilities**. Some versions call it **Create and edit files**. On a Team or Enterprise plan, an owner may need to allow it.
- **Something else:** [open an issue](https://github.com/IHarisImran/claude-skills/issues).

## Contributing

1. Fork the repository
2. Create a branch for your work
3. Follow [CONTRIBUTING.md](CONTRIBUTING.md) to add or change a skill
4. Submit a pull request

## Updating

- **Claude Code:** run `/plugin`, open the **Marketplaces** tab, select `iharisimran-skills` and choose **Update marketplace**. You can turn on auto-update in the same menu.
- **Claude Desktop or manual:** download the skill again and repeat the installation steps.

## License

MIT License. See [LICENSE](LICENSE) for details.
