@echo off

reg delete "HKEY_CLASSES_ROOT\*\shell\Open with VSCode" /f
reg delete "HKEY_CLASSES_ROOT\Directory\shell\Open with VSCode" /f
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\Open with VSCode" /f

echo VS Code personalizado eliminado (el oficial queda intacto)
pause
