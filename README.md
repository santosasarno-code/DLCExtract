# DLCExtract

A reduced Python/tkinter tool that extracts the files of a Nintendo Switch **DLC (add-on) `.nsp`**.
It uses the same native engine as NSExtract: decrypts straight out of the package, **no temp folder, no external tools**.

> You must supply your own `prod.keys`, dumped from your own console, and your own DLC file.
> This repository contains no keys and no game data. Use it for backups you are entitled to make.

## What it does
- Reads the DLC's Data / PublicData NCA (a RomFS only; DLC has no ExeFS) using the ticket inside the NSP
- Output: `<output>\<package name>\dlc\<DLC title ID>\...` (optional per-package subfolder)
- Shows file size, free space with a warning, per-file + total progress, timer, Reset; dark / light theme
- No extraction-mode options and no update field on purpose; only an optional **Verify** checkbox
  (NCA ID + RomFS hash tree: proves integrity, not authenticity)

## Setup
1. Python 3.8+ (tkinter is included on Windows).
2. Double-click `DLCExtract.bat` (installs `cryptography` on first run), or:
   ```
   python -m pip install -r requirements.txt
   python dlcextract_gui.py
   ```
3. Pick your `prod.keys`, the DLC `.nsp` and an output folder.

## Limits
- DLC with a **personalized** ticket cannot be decrypted (needs a console-unique key); common-ticket DLC works
- No NSZ / XCZ, no `.nup`; `.xci` untested
- Tested on one real DLC: Fire Emblem: Three Houses "Additional Quests" (PublicData NCA, common ticket,
  NCA ID + hash tree verified). Packages with several DLC NCAs use the same code path but are untested.
- Base games: use **NSExtract** instead (it also extracts DLC automatically).

## License
MIT, see `LICENSE`.
