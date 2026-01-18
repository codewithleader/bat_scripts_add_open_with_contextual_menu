@echo off
SET VSCODE_PATH="C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe"

REM Para archivos
reg add "HKEY_CLASSES_ROOT\*\shell\Open with VSCode" /ve /d "Open with VSCode" /f
reg add "HKEY_CLASSES_ROOT\*\shell\Open with VSCode\command" /ve /d "%VSCODE_PATH% \"%%1\"" /f

REM Para carpetas
reg add "HKEY_CLASSES_ROOT\Directory\shell\Open with VSCode" /ve /d "Open with VSCode" /f
reg add "HKEY_CLASSES_ROOT\Directory\shell\Open with VSCode\command" /ve /d "%VSCODE_PATH% \"%%1\"" /f

REM Para fondo de carpeta (click derecho en espacio vacío)
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with VSCode" /ve /d "Open with VSCode" /f
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with VSCode\command" /ve /d "%VSCODE_PATH% \"%%V\"" /f

echo Open with VSCode agregado al menu contextual
pause
