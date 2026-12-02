@echo off
cd /d "%~dp0"
python -c "import cryptography" 2>nul || (echo Installing required libraries ... & python -m pip install cryptography)
python "%~dp0dlcextract_gui.py"
if errorlevel 1 pause
