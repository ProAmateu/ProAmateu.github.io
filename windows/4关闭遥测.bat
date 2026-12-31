@echo off
title 锁定诊断数据与遥测服务
color 0E

echo =========================================
echo    正在写入诊断数据策略...
echo =========================================

:: 1. 强制写入诊断数据策略：AllowTelemetry = 0
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "ConfigureTelemetryOptInSettingsUx" /t REG_DWORD /d 1 /f >nul 2>&1

echo =========================================
echo    正在禁用遥测与错误报告服务...
echo =========================================

:: 2. 禁用核心遥测上传服务
reg add "HKLM\SYSTEM\CurrentControlSet\Services\DiagTrack" /v "Start" /t REG_DWORD /d 4 /f >nul 2>&1
net stop DiagTrack >nul 2>&1

:: 3. 禁用 WAP 推送遥测相关服务
reg add "HKLM\SYSTEM\CurrentControlSet\Services\dmwappushservice" /v "Start" /t REG_DWORD /d 4 /f >nul 2>&1
net stop dmwappushservice >nul 2>&1

:: 4. 禁用 Windows 错误报告服务
reg add "HKLM\SYSTEM\CurrentControlSet\Services\WerSvc" /v "Start" /t REG_DWORD /d 4 /f >nul 2>&1
net stop WerSvc >nul 2>&1

echo =========================================
echo    正在锁定关键注册表权限...
echo =========================================

:: 5. 创建临时权限配置文件，剥夺写入权限，仅保留读取
echo HKEY_LOCAL_MACHINE\SOFTWARE\Policies\Microsoft\Windows\DataCollection [2 8 19] > "%temp%\lock_diag_all.txt"
echo HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\DiagTrack [2 8 19] >> "%temp%\lock_diag_all.txt"
echo HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\dmwappushservice [2 8 19] >> "%temp%\lock_diag_all.txt"
echo HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\WerSvc [2 8 19] >> "%temp%\lock_diag_all.txt"

:: 6. 执行权限锁定
regini "%temp%\lock_diag_all.txt" >nul 2>&1
del "%temp%\lock_diag_all.txt" >nul 2>&1

echo.
echo =========================================
echo    诊断数据策略与核心遥测服务已彻底锁定！
echo =========================================
pause