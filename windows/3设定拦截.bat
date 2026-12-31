@echo off
title 锁定云盘自启动权限
color 0B

echo =========================================
echo    正在解除运行拦截...
echo =========================================

:: 1. 清除 DisallowRun 策略，允许手动运行
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" /f >nul 2>&1

echo =========================================
echo    正在清理云盘自启动项...
echo =========================================

:: 2. 清理用户级 Run 键中的云盘启动项
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "QuarkCloudDrive" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "BaiduNetdisk" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "Nutstore" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "aDrive" /f >nul 2>&1

:: 3. 清理系统级 Run 键中的云盘启动项
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "QuarkCloudDrive" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "BaiduNetdisk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "Nutstore" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" /v "aDrive" /f >nul 2>&1

:: 4. 清理 RunOnce 键
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v "QuarkCloudDrive" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v "BaiduNetdisk" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v "Nutstore" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v "aDrive" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "QuarkCloudDrive" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "BaiduNetdisk" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "Nutstore" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce" /v "aDrive" /f >nul 2>&1

echo =========================================
echo    正在锁定启动项注册表权限...
echo =========================================

:: 5. 锁定 Run / RunOnce 键，仅保留读取权限，禁止写入
echo HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Run [2 8 19] > "%temp%\lock_startup.txt"
echo HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Run [2 8 19] >> "%temp%\lock_startup.txt"
echo HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\RunOnce [2 8 19] >> "%temp%\lock_startup.txt"
echo HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce [2 8 19] >> "%temp%\lock_startup.txt"

:: 6. 执行权限锁定
regini "%temp%\lock_startup.txt" >nul 2>&1
del "%temp%\lock_startup.txt" >nul 2>&1

echo.
echo =========================================
echo    云盘运行拦截已解除！
echo    自启动注册表已锁定，云盘无法再写入自启项！
echo =========================================
pause