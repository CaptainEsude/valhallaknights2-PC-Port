# Valhalla Knights 2: Battle Stance â€” Windows Playtest

Play the original adventure with your party, equipment, quests, music, and movies in a recompiled Windows host. The launcher uses the included game data and runs without a PSP EBOOT. The improvements below ship together in the playtest.

**This Game is still in development and completely free.**

If youâ€™d like to donate so I can keep working on major improvements, or just wanna buy me a Ghost, [you can support me on PayPal](https://paypal.me/Esude).

## Download and play

[Get the 0.03 Windows launcher](https://github.com/CaptainEsude/valhallaknights2-PC-Port/releases/download/v0.03/VK2BS-0.03-Launcher.zip). Extract **Valhalla Knights BS.exe** into its own folder and open it to install, update and play.

### Alternative Git setup

1. On a Windows PC with a DirectX 12 hardware GPU, download **[Setup.exe](https://github.com/CaptainEsude/valhallaknights2-PC-Port/raw/refs/heads/main/Setup.exe)** into a writable folder. For a standalone setup or a GitHub ZIP containing large-file pointers, install [Git for Windows](https://gitforwindows.org/) with Git LFS enabled. GitHub may ask you to sign in.
2. Double-click **Setup.exe**. It downloads a complete checkout into a `Windows Playtest` subfolder when needed. Inside an existing clone, it fetches missing large files. Allow space for the checkout, the Git LFS cache, and the assembled 3.8 GB texture pack.
3. Wait for **Ready to play**. Setup joins the two texture parts and verifies the result against its SHA-256 hash. You can run setup again to check an existing pack.
4. Open **Valhalla Knights BS.exe** in the folder printed by setup. Keep the launcher alongside `runtime` and `texture-packs`. Choose **New Game** for a fresh party or **Continue** ~~for your newest local save~~.

If you prefer Git, run these commands in PowerShell, then open the game launcher:

```powershell
git clone https://github.com/CaptainEsude/valhallaknights2-PC-Port.git
cd valhallaknights2-PC-Port
git lfs pull
.\Setup.exe
```

If setup reports a hash mismatch, keep your existing pack somewhere safe, run `git lfs pull` inside the clone, and rerun setup. For download failures, check GitHub access, Git LFS availability, and free disk space.

## Recent improvements

- **Party warp crossings.** Your equipped hero and conscious companions run left to right across black once per warp. Companions enter about a quarter-second apart, and the crossing is roughly 18% faster than the earlier single-file version. A two-character save was used to verify that both runners appear together.
- **Loading and minimap.** Inter-area warps request the destination before the crossing begins. The transition hides the minimap and its blue arrow and restores normal map behavior afterward. An inn-to-town round trip was tested in both directions. The archive update covers 535 transition sites in 468 warp, warp-NPC, and door scripts.
- **Aspect ratio and transitions.** Full-screen fades use the full render target. The title artwork fills the height on 16:10 displays, and the full-canvas clipping fix addresses the cropped interaction hand at counters. The opening movie and framebuffer presentation received scaling updates. Ordinary door transitions fade through black.

## Included improvements

| Area | What ships in the playtest |
| --- | --- |
| Windows runtime | The Windows launcher starts the recompiled game host with the packaged field initialization data, original scene and equipment archives, movies, and music. |
| Display settings | Title menu **Options** provides desktop/native output and fitting presets through 4K, graphics quality, and master volume. F11 toggles borderless and windowed display. Apply settings and restart after changing graphics quality. |
| Camera and HUD | The 3D view follows the window aspect ratio. The minimap, party row, parchment menus, cursor, and help panels have screen-aware positioning. Horizontal right-stick input turns the field camera with analog speed. |
| Artwork and text | The package includes the 4Ã— artwork pack, a catalog for integer texture scaling, enhanced font artwork, and UI filtering. Graphics quality selects the world texture tier. |
| Color | Material grading boosts muted colors and lifts midtones while preserving the original vertex lighting and fog. The packaged settings control strength, vibrance, and midtone lift. |
| Movement and controllers | Keyboard diagonals and analog sticks use circular movement. Xbox/XInput, standard DualSense over USB or Bluetooth, and Steam Input gamepad layouts have support. Input is released on focus changes and disconnects. |
| Music and speech | The playtest includes a soundtrack assignment and its audio clip. With a dialogue bubble open, F9 starts recording from the default microphone. Space trims, saves, and links the take. Matching dialogue can replay it. |
| Gameplay configuration | The packaged behavior settings include 22 recipe entries covering class-pair names, named behaviors, and the disabled Cleanse Punish recipe. |
| Saves and text entry | ~~The inn has a native save confirmation and keeps the previous manual save as a backup. Three rotating autosaves support area checkpoints. Continue picks the newest valid save.~~ Native name entry accepts keyboard input. |
| Diagnostics | F8 captures a rendering interval. Exit the game normally to write the detailed capture. Session logs record frame timing, GPU work, scene requests, and sampled player positions for troubleshooting. |

## Controls and saves

Use **WASD** to move, **arrow keys** for the D-pad, **K** to confirm/interact, **L** to cancel, **J** for Square, and **I** for Triangle. **Enter** is Start and **Backspace** is Select. The full bindings, controller setup, and recording controls are in [CONTROLS.txt](CONTROLS.txt).

~~Saves are local to `runtime/bin/saves/NPUH10041/`. Back up that folder before replacing or moving an installation.~~ A new download starts with your own save history.

## Reporting bugs and slowdowns

1. When a visual glitch or slowdown happens, press **F8 once**. If it happens while moving, continue along the same route for about 10 seconds. A screenshot also helps show what you saw.
2. Exit the game normally so it finishes writing the F8 capture. If the game crashed or never opened, share whatever logs it wrote.
3. Open the `logs` folder beside **Valhalla Knights BS.exe** and choose the `play-...` folder for that session. Attach `stderr.log` for rendering and frame timing, `events.tsv` for in-game events, and `launcher.log` for startup or exit problems. If F8 produced `preview-geometry.bin` and `preview-geometry.bin.tsv`, keep them together. If the capture is too large to attach, start with the text logs.
4. [Open a GitHub issue](https://github.com/CaptainEsude/valhallaknights2-PC-Port/issues). Include the area or nearest landmark, steps to reproduce, what you expected, and what happened. For graphics issues, include your GPU, resolution, graphics preset, and whether the issue continued when you stopped moving. Review local file paths before sharing logs publicly.

## Playtest status

Domerul Forest can lose frame rate during movement on Ultra. A 2560 Ã— 1600 test measured about 54â€“55 FPS during movement and approximately 60 FPS after settling. This is an open performance issue. Broader warp coverage, full-party behavior across all locations, and physical controller testing remain ongoing.

## 0.02 release notes

The crossed-out instructions above describe the 0.01 build. In 0.02, **Continue** opens five manual save slots and one autosave. The inn and crystals use the in-game parchment. Back up the entire `runtime/bin/saves/` folder when upgrading.

- Save slots preview the character, equipment and idle animation. Character names can be typed directly on the creation screen.
- The title artwork and Continue parchment support higher-resolution presentation. Select **Close Game** below **Options**, or press **Alt+F4**, to exit and finish writing session logs.
- The Monk's eligible battle recovery restores 1 HP every two seconds. Guild noticeboards now show their original wood grain.

See the [versioned changelog](CHANGELOG.md) for the full update and download instructions.

## Windows Playtest 0.03 — Automatic updates

[Download the Windows launcher ZIP](https://github.com/CaptainEsude/valhallaknights2-PC-Port/releases/download/v0.03/VK2BS-0.03-Launcher.zip). Extract **Valhalla Knights BS.exe** into its own folder and open it whenever you play. It checks GitHub, verifies downloads and starts the game. Windows provides the framework it uses. Git and Git LFS are optional.

- The first run downloads the game and artwork. Later launches skip current packages and reuse verified artwork when possible.
- If GitHub is offline or an update fails, the launcher can start the installed game.
- Existing launcher users can open the new executable to use their current player installation. Saves and logs live under `%LOCALAPPDATA%\VK2BS Player\player-data`. This corrected 0.03 package replaces the separate updater.

### Portable play

Extract **VK2BS-0.03-Game.zip** and **VK2BS-0.03-Artwork.zip** into the same folder and open **Valhalla Knights BS.exe**. For an existing portable installation, back up `runtime/bin/saves` and your settings first. You can reuse the 0.03 artwork. Portable saves and logs stay in the original folder during launcher updates.

Gameplay and artwork carry forward from 0.02. **Setup.exe** is also available for Git-based installs.
