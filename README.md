# qwen3-8b-llama.cpp

running qwen3 8b locally with llama.cpp

## setup

you need windows 10/11, at least 16gb ram, and like 6gb of free disk space

## getting started

first grab the latest cpu build of llama.cpp from https://github.com/ggml-org/llama.cpp/releases and extract it into the llama.cpp folder

then download the model

```
curl -L -o models/Qwen3-8B-Q4_K_M.gguf https://huggingface.co/Qwen/Qwen3-8B-GGUF/resolve/main/Qwen3-8B-Q4_K_M.gguf
```

## running it

for chat just run

```
llama.cpp/llama-cli -m models/Qwen3-8B-Q4_K_M.gguf -c 4096 --jinja
```

or if you want the web ui

```
llama.cpp/llama-server -m models/Qwen3-8B-Q4_K_M.gguf -c 4096 --jinja
```

then go to http://localhost:8080

you can also just double click run.bat

## notes

the model is q4_k_m quantized so its about 5gb. runs on cpu with avx2. if you want to disable the thinking mode put `/no_think` in the system prompt
