@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo   ECM Launcher - Windows executable builder
echo ==========================================

if not exist ".venv\Scripts\python.exe" (
    where py >nul 2>nul
    if errorlevel 1 (
        python -m venv .venv
    ) else (
        py -3 -m venv .venv
    )
    if errorlevel 1 exit /b 1
)

set "PY=%CD%\.venv\Scripts\python.exe"
"%PY%" -m pip install --upgrade pip
if errorlevel 1 exit /b 1
"%PY%" -m pip install -r requirements.txt pyinstaller
if errorlevel 1 exit /b 1
if not exist assets\logo\applogo\app_icon.ico (
    "%PY%" -c "from PIL import Image; image=Image.open(r'assets/logo/applogo/app_icon.png').convert('RGBA'); image.save(r'assets/logo/applogo/app_icon.ico', format='ICO', sizes=[(16,16),(24,24),(32,32),(48,48),(64,64),(128,128),(256,256)])"
    if errorlevel 1 exit /b 1
)

if not exist client-mods mkdir client-mods
if not exist build mkdir build
if not exist offline-payload\ECM262-offline.zip (
    echo ERROR: offline-payload\ECM262-offline.zip is missing.
    echo Prepare the complete Fabric 26.2 offline payload before building the self-contained setup.
    exit /b 1
)

"%PY%" -m PyInstaller --noconfirm --clean --onefile --windowed ^
    --name ECMLauncher ^
    --icon "%CD%\assets\logo\applogo\app_icon.ico" ^
    --add-data "%CD%\assets;assets" ^
    --add-data "%CD%\client-mods;client-mods" ^
    --collect-all customtkinter ^
    --collect-all minecraft_launcher_lib ^
    --collect-all keyring ^
    --copy-metadata keyring ^
    --hidden-import keyring.backends.Windows ^
    --hidden-import PIL.ImageTk ^
    --distpath build\dist ^
    --workpath build\work ^
    --specpath build ^
    main.py
if errorlevel 1 exit /b 1

if not exist release mkdir release
copy /y "build\dist\ECMLauncher.exe" "release\ECMLauncher.exe" >nul
if errorlevel 1 exit /b 1

echo.
echo Building the separate Windows setup program...
"%PY%" -m PyInstaller --noconfirm --clean --onefile --windowed ^
    --name ECM262Setup ^
    --icon "%CD%\assets\logo\applogo\app_icon.ico" ^
    --add-data "%CD%\assets;assets" ^
    --add-data "%CD%\client-mods;client-mods" ^
    --add-data "%CD%\offline-payload\ECM262-offline.zip;offline-payload" ^
    --collect-all customtkinter ^
    --collect-all minecraft_launcher_lib ^
    --collect-all keyring ^
    --copy-metadata keyring ^
    --hidden-import keyring.backends.Windows ^
    --hidden-import PIL.ImageTk ^
    --distpath build\setup-dist ^
    --workpath build\setup-work ^
    --specpath build\setup-spec ^
    setup_main.py
if errorlevel 1 exit /b 1

copy /y "build\setup-dist\ECM262Setup.exe" "release\ECM262Setup.exe" >nul
if errorlevel 1 exit /b 1

echo.
echo Build complete: release\ECMLauncher.exe and release\ECM262Setup.exe
echo The setup EXE embeds the complete 26.2 offline game payload and all client mods.
echo Launcher data is stored in %%APPDATA%%\.ecmbro.
endlocal
