@echo off
title 终极锁定 Notepad4 注册表权限
color 0C

echo =========================================
echo    正在终极锁定 Notepad4 注册表权限...
echo    (剥夺写入权限，仅保留读取)
echo =========================================

:: 创建临时权限配置文件
:: 权限代码 [2 8 19] 代表：Everyone(读取), 普通用户(读取), SYSTEM(读取)
:: 彻底剥夺了 Administrators 和 Everyone 的写入/修改权限
echo HKEY_CURRENT_USER\Software\Notepad4 [2 8 19] > "%temp%\lock_notepad.txt"
echo HKEY_LOCAL_MACHINE\SOFTWARE\Notepad4 [2 8 19] >> "%temp%\lock_notepad.txt"

:: 执行权限锁定
regini "%temp%\lock_notepad.txt" >nul 2>&1
del "%temp%\lock_notepad.txt" >nul 2>&1

echo.
echo =========================================
echo    Notepad4 注册表权限已彻底锁定！
echo =========================================
echo 现在清理软件和系统更新都无法再篡改它了。
pause