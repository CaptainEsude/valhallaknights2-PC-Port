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
