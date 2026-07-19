@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "LOG=%TEMP%\BlackCatPet-startup.log"

>"%LOG%" echo 小黑猫启动诊断
>>"%LOG%" echo 时间：%date% %time%
>>"%LOG%" echo 程序目录：%CD%
>>"%LOG%" echo.

echo 正在启动并收集诊断信息，请不要关闭这个窗口。
echo 日志位置：%LOG%
echo.

powershell.exe -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Launch.ps1" >>"%LOG%" 2>&1
set "EXIT_CODE=%ERRORLEVEL%"

>>"%LOG%" echo.
>>"%LOG%" echo PowerShell 退出代码：%EXIT_CODE%

echo 小黑猫已经退出，诊断结果如下：
echo ==================================================
type "%LOG%"
echo ==================================================
echo.
echo 请把上面的内容或这个文件发给我：
echo %LOG%
pause
