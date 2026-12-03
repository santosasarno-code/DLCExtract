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

## Requirements (new users start here)
| What | Details |
|---|---|
| Operating system | Windows 10 / 11 (main target). Linux and macOS should also work if Tk is installed (untested by me on macOS). |
| Python | **3.9 or newer** from https://www.python.org/downloads/ . In the installer tick **"Add python.exe to PATH"** and keep **tcl/tk and IDLE** selected (that is tkinter, the GUI library). Developed and tested on Python 3.13; older versions are probably fine but untested. |
| Python libraries | `cryptography` (>=41) . Installed automatically by the `.bat` on first run (needs internet once), or `python -m pip install -r requirements.txt`. |
| Your own `prod.keys` | Dumped from **your own** Switch (for example with Lockpick_RCM). Not included, not downloadable from here. The DLC must contain its ticket (normal for eShop `.nsp`). |
| Disk space | Free space on the output drive for the extracted files. No temp folder is used. The app shows an estimate and warns you. |
| RAM / CPU | Small: a few 8 MB chunks in memory per thread (max 4 threads). Any normal PC works. |
| Linux only | Install Tk first, for example `sudo apt install python3-tk`. Then `python3 -m pip install -r requirements.txt` and run the `.py` file. |

If double-clicking the `.bat` closes immediately or says Python is missing, install Python as above and try again.
If antivirus blocks a freshly downloaded `.bat`, read it first (it only checks Python and runs `pip install`) and allow it.

## Run
1. Double-click `DLCExtract.bat` (or `python dlcextract_gui.py`).
2. Pick your `prod.keys`, the DLC `.nsp` and an output folder, then **Start extraction**.

## Limits
- DLC with a **personalized** ticket cannot be decrypted (needs a console-unique key); common-ticket DLC works
- No NSZ / XCZ, no `.nup`; `.xci` untested
- Tested on one real DLC: Fire Emblem: Three Houses "Additional Quests" (PublicData NCA, common ticket,
  NCA ID + hash tree verified). Packages with several DLC NCAs use the same code path but are untested.
- Base games: use **NSExtract** instead (it also extracts DLC automatically).

## License
MIT, see `LICENSE`.
