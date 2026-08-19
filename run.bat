@echo off
echo starting qwen3 8b server
echo go to http://localhost:8080
echo.
"%~dp0llama.cpp\llama-server.exe" -m "%~dp0models\Qwen3-8B-Q4_K_M.gguf" -c 4096 --jinja
