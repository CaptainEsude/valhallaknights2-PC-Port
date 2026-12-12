# December 12, 2026

## Windows Playtest 0.03 — Automatic updates

[Download VK2BS-Player.exe](https://github.com/CaptainEsude/valhallaknights2-PC-Port/releases/download/v0.03/VK2BS-Player.exe) and run it each time you play. If you already downloaded this launcher with 0.02, open your existing copy.

- The launcher checks GitHub for a stable release before downloading. A fresh installation needs both packages. Players updating from 0.02 can reuse the verified artwork.
- Each downloaded ZIP is checked against GitHub's SHA-256 digest. If the update fails or GitHub is offline, the launcher can start the installed copy.
- Saves, logs and display settings carry over between launcher updates. The launcher uses Windows' built-in .NET Framework and requires no Git or Git LFS installation.

This release focuses on installation and updates. Gameplay and artwork are carried forward from 0.02.

### Moving from a portable copy

Run the player launcher once, then close the game. Back up both save folders before copying the contents of your portable `runtime/bin/saves` into `%LOCALAPPDATA%\VK2BS Player\player-data\runtime\bin\saves`. Session logs are under `%LOCALAPPDATA%\VK2BS Player\player-data\logs`.

### Manual installation

Extract **VK2BS-0.03-Game.zip** and **VK2BS-0.03-Artwork.zip** into the same folder. Open **Valhalla Knights BS.exe** for portable play. **Setup.exe** remains available for the Git-based installation.

# Windows Playtest 0.02

December 11, 2026

## 0.02 changes since 0.01

- Continue opens a parchment slot picker on the title screen. Five manual slots and one dedicated autosave keep separate journeys available.
- Inn and crystal saves use the in-game picker. Occupied slots preview the saved character with equipment and idle animation. Continue preloads previews for smoother selection.
- Character names appear directly in the creation screen using the game's lettering. The save picker accepts the game's keyboard and controller inputs.
- Title artwork and the Continue parchment have been filtered for higher-resolution displays. Close Game sits below Options with the original lettering and animated feather.
- Alt+F4 and Close Game run normal shutdown and finish writing session logs. Press F8 during a glitch, then close normally and share the newest folder under logs.
- The Monk class passive recovers 1 HP every two seconds during eligible battle updates.
- The guild noticeboards show their original wood grain and room shading. The opacity fix was confirmed in playtesting.

## 0.01 baseline

The earlier repository build used the inn confirmation dialog, three rotating autosaves, and automatic selection of the newest valid save on Continue. The README from that build remains available in Git history at bf9bfd7.

## Download and play

For a self-contained download, extract the complete Windows playtest archive to a writable folder and run **Valhalla Knights BS.exe**. **Setup.exe** is an alternative that fetches the playtest through Git and Git LFS. Back up the entire **runtime/bin/saves** folder before upgrading.

Domerul Forest can still slow down during movement on Ultra. Full-party transitions and controller coverage are still being tested.
