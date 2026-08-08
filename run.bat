@echo off
echo Starting Qwen3-8B server...
echo Web UI will be at http://localhost:8080
echo Press Ctrl+C to stop.
echo.
"%~dp0llama.cpp\llama-server.exe" -m "%~dp0models\Qwen3-8B-Q4_K_M.gguf" -c 4096
