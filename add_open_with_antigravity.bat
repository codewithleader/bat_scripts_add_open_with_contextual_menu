@echo off
SET ANTIGRAVITY_PATH="C:\Users\%USERNAME%\AppData\Local\Programs\Antigravity\Antigravity.exe"

REM ========================
REM Archivos
REM ========================
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Antigravity" /ve /d "Open with Antigravity" /f
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Antigravity\command" /ve /d "%ANTIGRAVITY_PATH% \"%%1\"" /f
reg add "HKEY_CLASSES_ROOT\*\shell\Open with Antigravity" /v Icon /t REG_SZ /d %ANTIGRAVITY_PATH% /f

REM ========================
REM Carpetas
REM ========================
reg add "HKEY_CLASSES_ROOT\Directory\shell\Open with Antigravity" /ve /d "Open with Antigravity" /f
reg add "HKEY_CLASSES_ROOT\Directory\shell\Open with Antigravity\command" /ve /d "%ANTIGRAVITY_PATH% \"%%1\"" /f
reg add "HKEY_CLASSES_ROOT\Directory\shell\Open with Antigravity" /v Icon /t REG_SZ /d %ANTIGRAVITY_PATH% /f

REM ========================
REM Fondo de carpeta
REM ========================
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with Antigravity" /ve /d "Open with Antigravity" /f
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with Antigravity\command" /ve /d "%ANTIGRAVITY_PATH% \"%%V\"" /f
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with Antigravity" /v Icon /t REG_SZ /d %ANTIGRAVITY_PATH% /f

echo Open with Antigravity agregado correctamente con icono
pause
