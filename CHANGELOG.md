# December 12, 2026

## Windows Playtest 0.03 — Automatic updates

[Download the Windows launcher ZIP](https://github.com/CaptainEsude/valhallaknights2-PC-Port/releases/download/v0.03/VK2BS-0.03-Launcher.zip). Extract **Valhalla Knights BS.exe** into its own folder and open it whenever you play. It checks GitHub, verifies downloads and starts the game. Windows provides the framework it uses. Git and Git LFS are optional.

- The first run downloads the game and artwork. Later launches skip current packages and reuse verified artwork when possible.
- If GitHub is offline or an update fails, the launcher can start the installed game.
- Existing launcher users can open the new executable to use their current player installation. Saves and logs live under `%LOCALAPPDATA%\VK2BS Player\player-data`. This corrected 0.03 package replaces the separate updater.

### Portable play

Extract **VK2BS-0.03-Game.zip** and **VK2BS-0.03-Artwork.zip** into the same folder and open **Valhalla Knights BS.exe**. For an existing portable installation, back up `runtime/bin/saves` and your settings first. You can reuse the 0.03 artwork. Portable saves and logs stay in the original folder during launcher updates.

Gameplay and artwork carry forward from 0.02. **Setup.exe** is also available for Git-based installs.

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
