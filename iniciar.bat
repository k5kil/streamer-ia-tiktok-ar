@echo off
chcp 65001 >nul
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 goto sin_python
python -m pip install --quiet --disable-pip-version-check aiohttp edge-tts
python -m pip install --quiet --disable-pip-version-check arabic-reshaper python-bidi >nul 2>nul
python script.py
pause
exit /b

:sin_python
powershell -NoProfile -Command "Add-Type -AssemblyName PresentationFramework; [void][System.Windows.MessageBox]::Show([regex]::Unescape('\u0644\u0645 \u0623\u062c\u062f Python \u0639\u0644\u0649 \u062c\u0647\u0627\u0632\u0643. \u062b\u0628\u0651\u062a\u0647 \u0645\u0646 \u0645\u0648\u0642\u0639 python.org\u060c \u0648\u0639\u0646\u062f \u0627\u0644\u062a\u062b\u0628\u064a\u062a \u0641\u0639\u0651\u0644 \u062e\u064a\u0627\u0631 Add python.exe to PATH\u060c \u062b\u0645 \u0627\u0641\u062a\u062d \u0647\u0630\u0627 \u0627\u0644\u0645\u0644\u0641 \u0645\u0646 \u062c\u062f\u064a\u062f.'),[regex]::Unescape('\u0633\u062a\u0631\u064a\u0645\u0631 \u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a'))"
exit /b
