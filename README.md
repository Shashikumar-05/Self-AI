# Self-AI

Local LLM server setup running **Qwen3-4B-Thinking-2507 (`Q4_K_M`)** with **llamafile v0.10.5**.

> **Note:** The binary and model weights are excluded from Git via `.gitignore` because they exceed GitHub's 100 MB per-file limit (`llamafile-0.10.5.exe` is ~335 MB and `qwen3-4b-thinking-2507.Q4_K_M.gguf` is ~2.33 GB).

## Prerequisites / Downloads

Place both files in the root folder of this repository:

1. **llamafile v0.10.5**  
   Download from the official releases page:  
   https://github.com/mozilla-ai/llamafile/releases  
   (Expected filename: `llamafile-0.10.5.exe` — `llamafile-0.10.5.exe.exe` and other `llamafile*.exe` names are also auto-detected.)

2. **Qwen3-4B-Thinking-2507 (Q4_K_M GGUF, ~2.5 GB)**  
   Download `Q4_K_M.gguf` from Hugging Face, for example:
   - https://huggingface.co/unsloth/Qwen3-4B-Thinking-2507-GGUF
   - https://huggingface.co/lmstudio-community/Qwen3-4B-Thinking-2507-GGUF  
   Save it in this folder as `qwen3-4b-thinking-2507.Q4_K_M.gguf` (or any single `*.gguf` file).

## Running Locally

### Option 1: Double-click (`run.bat`)
Run `run.bat` from Command Prompt or Explorer.

### Option 2: PowerShell (`run.ps1`)
```powershell
.\run.ps1
```

Optional parameters:
```powershell
.\run.ps1 -Port 8080 -CtxSize 4096
.\run.ps1 -Model "your-model.gguf" -Port 8081
```

### Option 3: Direct command
```powershell
.\llamafile-0.10.5.exe -m qwen3-4b-thinking-2507.Q4_K_M.gguf --server --port 8080
```

## Accessing the Server

Once the model finishes loading, open:

- **Web UI & OpenAI-compatible API:** http://127.0.0.1:8080
- **API Base URL:** `http://127.0.0.1:8080/v1`

Default server notes:
- `llamafile` starts with `n_slots = 4`, `n_ctx_slot = 4096`, and `kv_unified = true`.
- By default CORS allows all origins (`*`) with no API key, which is intended for local-only use on `127.0.0.1`. Pass `--api-key YOUR_KEY` if you expose the server beyond localhost.
