# Qwen3-8B with llama.cpp

Running the Qwen3-8B language model locally using llama.cpp on CPU.

## Setup

### Requirements
- Windows 10/11 x64
- 16GB+ RAM
- ~6GB free disk space

### 1. Download llama.cpp
Download the latest CPU release from [llama.cpp releases](https://github.com/ggml-org/llama.cpp/releases) and extract to `llama.cpp/`.

### 2. Download the model
Download the Q4_K_M quantized GGUF from Hugging Face:
```bash
curl -L -o models/Qwen3-8B-Q4_K_M.gguf https://huggingface.co/Qwen/Qwen3-8B-GGUF/resolve/main/Qwen3-8B-Q4_K_M.gguf
```

### 3. Run

**Interactive chat:**
```bash
llama.cpp/llama-cli -m models/Qwen3-8B-Q4_K_M.gguf -c 4096
```

**Web UI + API server:**
```bash
llama.cpp/llama-server -m models/Qwen3-8B-Q4_K_M.gguf -c 4096
```
Then open http://localhost:8080

## Model Details
- **Model:** Qwen3-8B
- **Quantization:** Q4_K_M (~5GB)
- **Backend:** CPU (AVX2)
- **Framework:** llama.cpp
