@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo [1/3] Dang tao bieu tuong ung dung (.ico)...
".venv\Scripts\python.exe" -c "from src.tray import create_alarm_icon_image; img = create_alarm_icon_image(256); img.save('app_icon.ico', format='ICO', sizes=[(16,16),(32,32),(48,48),(64,64),(128,128),(256,256)])"
if errorlevel 1 (
    echo Loi khi tao icon!
    pause
    exit /b 1
)

echo [2/3] Dang dong goi thanh file SpotifyAlarmClock.exe (PyInstaller)...
".venv\Scripts\pyinstaller.exe" ^
    --noconfirm ^
    --clean ^
    --onefile ^
    --windowed ^
    --name "SpotifyAlarmClock" ^
    --icon "app_icon.ico" ^
    --collect-all customtkinter ^
    --hidden-import pystray._win32 ^
    --hidden-import comtypes.stream ^
    main.py

if errorlevel 1 (
    echo Dong goi that bai!
    pause
    exit /b 1
)

echo [3/3] Hoan tat! File .exe nam tai: "%~dp0dist\SpotifyAlarmClock.exe"
pause
