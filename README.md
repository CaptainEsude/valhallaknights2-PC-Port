# valhallaknights2-PC-Port
Updating Valhalla Knights 2 BS port to PC

## Running the Windows playtest

After cloning with Git LFS installed, open PowerShell in the repository folder and run the following commands once to download and assemble the texture pack. Setup verifies its SHA-256 hash.

```powershell
git lfs pull
powershell -NoProfile -ExecutionPolicy Bypass -File .\Prepare-Playtest.ps1
```

Launch **Valhalla Knights BS.exe** from that folder.
