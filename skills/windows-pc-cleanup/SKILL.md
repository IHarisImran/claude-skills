---
name: windows-pc-cleanup
description: Guided, phased cleanup and speed-up of a Windows PC, with the user's approval before every change and before/after bars for disk and RAM. Use this skill whenever the user wants to clean, optimize, declutter, speed up or "reset" their Windows computer, says the PC is slow, the C drive is full or low on space, asks what is eating disk or RAM, wants to remove bloatware or old apps, or wants fewer apps starting with Windows, even if they only mention one of these. Also use it for a repeat checkup after an earlier cleanup. Not for a factory reset or reinstalling Windows.
---

# Windows PC cleanup

Guide a non-technical person through a cleanup, one phase at a time. They must be able to trust that nothing disappears without their yes, so go slower rather than guess.

If this PC was cleaned before, ask which earlier choices still stand (apps to keep, what may start with Windows, power mode) and don't offer to undo them.

## Ground rules

- **Ask before every change.** Show what, how big, and what happens to it, then wait for a yes in chat. A yes covers only the items listed. If they exclude something, leave it alone.
- **Recycle Bin by default.** Permanently delete only caches and temp files that rebuild themselves, and say so when asking. Emptying the bin is its own approval: list the contents first, including items you did not put there.
- **Stay out of private data.** In browser profiles touch only cache folders. Never open passwords, cookies, `.env`, keys or personal documents. Folder names and sizes are enough to make decisions.
- **Say it first.** Before each command that changes something, say in one phrase what it does. Announce any administrator prompt; the user clicks Yes.
- **Measure, don't assume.** Read back every change and report failures plainly. If free space did not rise as expected, say so.
- **Plain language.** Short tables. Match the tone the user asks for.

End each phase with before/after bars from `scripts/snapshot.ps1`, and one question if a decision is needed.

## Snapshot script

`scripts/snapshot.ps1` only reads, apart from writing the file you pass to `-Out`. It reports disk, RAM, top apps, startup entries, cache sizes and the Recycle Bin.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File <skill>\scripts\snapshot.ps1 -Out <folder>\snapshot-start.txt
```

Add `-Quick` to skip the slow folder sizes. Save a starting snapshot somewhere that survives a restart.

## Phases

**1. Diagnosis (read only).** Run the snapshot. Also check drive health, battery wear, antivirus, graphics card, and the largest folders. Explain what is wrong in a table. Ask what they use the PC for and which apps matter.

**2. Safe garbage.** Temp files, crash dumps, browser caches, developer caches (npm, Yarn, Gradle, Puppeteer), Windows Update leftovers. Skip files that are recent or in use. Ask the user to close a browser before clearing its cache.

**3. Forgotten big things.** Old installers, duplicate zips, intermediate videos, old app versions, leftover updater folders, `.claude/worktrees`, Docker. Before proposing one, check whether it holds anything unsaved or not stored elsewhere (for a worktree: uncommitted or unpushed work) and rescue that first. See the Docker note below.

**4. Programs.** List installed programs by category with keep/remove advice. The user picks. Uninstall with the app's own uninstaller or `Remove-AppxPackage`, then confirm the removed apps are gone and the kept ones remain. Afterwards, offer the data folders left by removed apps.

**5. Startup and background.** Cover all the places apps start from: `Run` keys, Startup folder, Store app startup tasks, scheduled tasks and services. Disable rather than delete; export registry entries before deleting any. Some apps (Slack, Notion, Spotify) switch themselves back on, so tell the user which setting to turn off inside the app.

**6. Performance.** Offer separately: power mode while plugged in, Game Mode, transparency, animations, Windows tips and ads, and the high-performance GPU for named games. Check that the hardware exists first; many laptops have one GPU. Best performance means more heat and noise, so let the user choose.

**7. Final check.** Ask for a **Restart** (not Shut down, which can keep part of Windows in memory), after saving work. Wait about 5 minutes after sign-in, because high CPU right after startup is normal. Run the snapshot, compare with the start, and confirm the startup changes held. Say what is normal for this PC and when to stop. Remind them to empty the Recycle Bin only after a few days of normal use with nothing missing.

Rough guide for a 16 GB PC: 4-6 GB RAM used after startup and 8-12 GB while working is fine. Keep about 15-20% of the drive free. The number of processes alone does not matter.

## Lessons from earlier runs

- **Administrator steps:** write a script to a temp folder, run it with `Start-Process powershell.exe -Verb RunAs -Wait`, have it write a log, then read the log.
- **Registry writes from the Claude desktop app** may land in the app's private copy of `HKCU`. Write to `HKEY_USERS\<user SID>` from the elevated script and read it back from outside.
- **Shared folders:** an old version in the app list may use the same folder as the current version. Compare install paths before uninstalling, or the working app can break.
- **Docker:** `docker builder prune` frees space inside the virtual disk, but the `.vhdx` file does not shrink by itself. Shut down Docker and WSL, then compact it with elevated `diskpart` (`select vdisk`, `attach vdisk readonly`, `compact vdisk`, `detach vdisk`). List images and volumes before and after; never prune volumes without a specific yes.
- **Recycle Bin moves:** use `Microsoft.VisualBasic.FileIO.FileSystem.DeleteDirectory` with `SendToRecycleBin`, skip folders containing links or very long paths, and check the item arrived.
- **Widgets:** Windows can refuse this change even for an administrator. Send the user to Settings > Personalization > Taskbar.
- **Store startup tasks:** state 1 is off by the user, 2 is on. An app's helper may still run after state 1, so check after the restart.
- **Power mode:** `powercfg /overlaysetactive` changes the mode for the current power source. Best performance is `overlay_scheme_max`; best efficiency is `961cc777-2547-4f9d-8174-7d86181b8a7a`.
