@echo off
title Reset Windows 11 Taskbar & Remove Pinned Shortcuts
echo Resetting Windows 11 Taskbar and removing all pinned shortcuts...
echo.

:: Stop Windows Explorer and Shell Experience Host
taskkill /f /im explorer.exe >nul 2>&1
taskkill /f /im shellexperiencehost.exe >nul 2>&1

:: Remove all pinned taskbar shortcuts and clear Taskband registry
DEL /F /S /Q /A "%AppData%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\*" >nul 2>&1
REG DELETE "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /F >nul 2>&1

:: Reset desktop streams and taskbar cache
REG DELETE "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Streams\Desktop" /F >nul 2>&1
del /f /s /q "%localappdata%\Packages\Microsoft.Windows.ShellExperienceHost_cw5n1h2txyewy\TempState\*" >nul 2>&1

:: Restart Windows Explorer
start explorer.exe

echo Taskbar reset and shortcut removal complete!
timeout /t 3 >nul
exit
