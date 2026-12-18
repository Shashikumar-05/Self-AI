param(
    [int]$Port = 8080,
    [string]$Model = "qwen3-4b-thinking-2507.Q4_K_M.gguf",
    [string]$Llamafile = "",
    [int]$CtxSize = 0
)

$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

if (-not $Llamafile) {
    $candidates = @("llamafile-0.10.5.exe.exe", "llamafile-0.10.5.exe")
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) {
            $Llamafile = $candidate
            break
        }
    }
    if (-not $Llamafile) {
        $match = Get-ChildItem -Filter "llamafile*.exe" | Select-Object -First 1
        if ($match) { $Llamafile = $match.Name }
    }
}

if (-not $Llamafile -or -not (Test-Path -LiteralPath $Llamafile)) {
    Write-Error "No llamafile executable found in '$PSScriptRoot'. Download it from https://github.com/mozilla-ai/llamafile/releases"
    exit 1
}

if (-not (Test-Path -LiteralPath $Model)) {
    $gguf = Get-ChildItem -Filter "*.gguf" | Select-Object -First 1
    if ($gguf) {
        $Model = $gguf.Name
    } else {
        Write-Error "Model file '$Model' not found in '$PSScriptRoot'. See README.md for download links."
        exit 1
    }
}

$argsList = @("-m", $Model, "--server", "--port", "$Port")
if ($CtxSize -gt 0) {
    $argsList += @("-c", "$CtxSize")
}

Write-Host "Starting $Llamafile with $Model on http://127.0.0.1:$Port"
& ".\$Llamafile" @argsList
