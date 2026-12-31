@echo off
title 锁定窗口贴靠功能
color 0D

echo =========================================
echo    正在强制开启窗口贴靠功能...
echo =========================================

:: 1. 强制开启核心贴靠开关
reg add "HKCU\Control Panel\Desktop" /v "WindowArrangementActive" /t REG_SZ /d "1" /f >nul 2>&1
reg add "HKCU\Control Panel\Desktop" /v "DockMoving" /t REG_SZ /d "1" /f >nul 2>&1

:: 2. 强制开启贴靠辅助功能（贴靠提示、自动调整大小、贴靠填充）
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "SnapAssist" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "JointResize" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "SnapFill" /t REG_DWORD /d 1 /f >nul 2>&1

echo =========================================
echo    正在锁定注册表权限...
echo =========================================

:: 3. 创建临时权限配置文件，剥夺写入权限，仅保留读取
echo HKEY_CURRENT_USER\Control Panel\Desktop\WindowArrangementActive [2 8 19] > "%temp%\lock_snap.txt"
echo HKEY_CURRENT_USER\Control Panel\Desktop\DockMoving [2 8 19] >> "%temp%\lock_snap.txt"
echo HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\SnapAssist [2 8 19] >> "%temp%\lock_snap.txt"
echo HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\JointResize [2 8 19] >> "%temp%\lock_snap.txt"
echo HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\SnapFill [2 8 19] >> "%temp%\lock_snap.txt"

:: 4. 执行权限锁定
regini "%temp%\lock_snap.txt" >nul 2>&1
del "%temp%\lock_snap.txt" >nul 2>&1

echo.
echo =========================================
echo    窗口贴靠功能已开启并彻底锁定！
echo =========================================
echo 正在重启资源管理器使设置生效...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe
pause