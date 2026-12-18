@echo off
setlocal EnableDelayedExpansion

cd /d "%~dp0"

set "PORT=8080"
set "MODEL=qwen3-4b-thinking-2507.Q4_K_M.gguf"
set "LLAMAFILE="

if exist "llamafile-0.10.5.exe.exe" (
    set "LLAMAFILE=llamafile-0.10.5.exe.exe"
) else if exist "llamafile-0.10.5.exe" (
    set "LLAMAFILE=llamafile-0.10.5.exe"
) else (
    for %%F in (llamafile*.exe) do (
        if not defined LLAMAFILE set "LLAMAFILE=%%F"
    )
)

if not defined LLAMAFILE (
    echo [ERROR] No llamafile executable found in "%cd%".
    echo Download llamafile v0.10.5 from: https://github.com/mozilla-ai/llamafile/releases
    pause
    exit /b 1
)

if not exist "%MODEL%" (
    for %%M in (*.gguf) do (
        if "!MODEL!"=="qwen3-4b-thinking-2507.Q4_K_M.gguf" set "MODEL=%%M"
    )
)

if not exist "%MODEL%" (
    echo [ERROR] Model file "%MODEL%" not found in "%cd%".
    echo See README.md for download links.
    pause
    exit /b 1
)

echo Starting %LLAMAFILE% with %MODEL% on http://127.0.0.1:%PORT%
".\%LLAMAFILE%" -m "%MODEL%" --server --port %PORT%
