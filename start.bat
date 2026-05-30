@echo off
echo Using: Python 3.12.4 (codex-shim env)
echo.

:: 从注册表读取用户环境变量（如果当前 session 里没有）
if "%XIAOMI_API_KEY%"=="" (
    for /f "delims=" %%A in ('powershell -Command "[System.Environment]::GetEnvironmentVariable('XIAOMI_API_KEY', 'User')"') do set XIAOMI_API_KEY=%%A
)
echo API Key: %XIAOMI_API_KEY:~0,10%... %XIAOMI_API_KEY:~-5%
echo.

C:\Users\13166\.conda\envs\codex-shim\python.exe -m codex_shim.cli --settings %~dp0.codex-shim\models.json
pause
