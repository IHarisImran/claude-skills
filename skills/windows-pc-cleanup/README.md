# windows-pc-cleanup

A guided cleanup for Windows PCs. Claude works through it one phase at a time, explains each step in plain language, and shows disk and RAM use before and after.

It is not a factory reset and does not reinstall Windows.

## Phases

| Phase | What happens |
| --- | --- |
| 1. Diagnosis | Checks disk, RAM, startup and drive health. Changes nothing |
| 2. Safe garbage | Clears caches, temp files, crash dumps and Windows Update leftovers |
| 3. Forgotten big things | Finds old installers, old app versions and Docker build cache |
| 4. Programs | Lists apps with advice. You choose what goes |
| 5. Startup | Stops apps you don't need from starting with Windows |
| 6. Performance | Offers power mode, visual effects, tips and ads settings |
| 7. Final check | Compares the numbers after a restart and says when to stop |

## Safety

The skill tells Claude to:

- Ask before every change, listing the items and their sizes.
- Send files to the Recycle Bin. Only caches and temp files that rebuild themselves are deleted permanently.
- Leave passwords, cookies, keys, `.env` files and personal documents unopened.
- Announce administrator prompts before they appear.

These are instructions, not a technical lock. Read each request before you approve it, and back up anything you can't replace.

## Requirements

- Windows 11 with Windows PowerShell 5.1, which is included. Windows 10 has not been tested.
- Claude Code on the PC you want to clean, either in the Claude desktop app (**Code** tab, **Local** session) or in a terminal. The Claude website and phone app can't clean your PC.
- A paid Claude plan for the Code tab.
- An administrator account for some steps.

## Usage

Install it with the [easy steps](https://github.com/IHarisImran/claude-skills#easy-install-no-commands) or the [developer steps](https://github.com/IHarisImran/claude-skills#as-a-plugin), then ask:

> My PC is slow and the C drive is full. Help me clean it up.

## Snapshot script

[`scripts/snapshot.ps1`](scripts/snapshot.ps1) reports disk, RAM, startup apps, cache sizes and the Recycle Bin. It changes nothing, and you can run it without Claude from this folder:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\snapshot.ps1
```

| Option | Effect |
| --- | --- |
| `-Quick` | Skips the folder sizes, which are the slow part |
| `-Out <file>` | Also saves the report to a file |

The report can include your Windows username and app names, so check it before sharing.
