@echo off
rem Opens Yazi. Quit with q and this terminal moves to the folder you were in; Q stays put.
set "_ycwd=%TEMP%\yazi-cwd-%RANDOM%.txt"
yazi.exe %* --cwd-file="%_ycwd%"
if not exist "%_ycwd%" goto done
rem Yazi writes UTF-8, so switch code pages while reading (Japanese folder names)
for /f "tokens=2 delims=:." %%c in ('chcp') do set "_ycp=%%c"
chcp 65001 >nul
for /f "usebackq delims=" %%d in ("%_ycwd%") do cd /d "%%d"
chcp %_ycp% >nul
del "%_ycwd%"
:done
set "_ycwd="
set "_ycp="
