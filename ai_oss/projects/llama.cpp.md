# llama.cpp

https://github.com/ggml-org/llama.cpp

一句话：**纯 C/C++ 实现的本地大模型推理引擎**，GGUF 量化格式的发源地，整个「本地 LLM」生态的基石（Ollama、LM Studio、KoboldCpp、Jan 等都建立在它之上），MIT 许可。

## 为什么重要

- 让大模型**不依赖 Python / PyTorch / CUDA 也能跑**：CPU、Apple Silicon（Metal）、NVIDIA（CUDA）、AMD（HIP/ROCm）、Vulkan、SYCL、Android、WebAssembly 全平台。
- 定义并推广 **GGUF** 单文件模型格式与 `Q4_K_M` 等量化等级，把 7B 模型压到几 GB，消费级设备可用。
- 无外部依赖、编译即可用，嵌入式 / 端侧 / 离线场景首选。

## 生态位置

```
GGUF 权重 ──> llama.cpp (ggml 张量库) ──> llama-server (OpenAI 兼容 API)
                                      └──> 各类 binding / GUI
Ollama = Go 服务层 + 模型管理 + 调度（底层 llama.cpp）
LM Studio / Jan / GPT4All / KoboldCpp / text-generation-webui / PocketPal = 上层封装
whisper.cpp / Stable Diffusion cpp = 同系列 ggml 生态（语音/图像）
```

## 常用构建与使用

```bash
git clone https://github.com/ggml-org/llama.cpp && cd llama.cpp
cmake -B build -DGGML_CUDA=ON      # 可选 CUDA / METAL / VULKAN
cmake --build build --config Release -j

# 量化（HF safetensors -> GGUF）
python convert_hf_to_gguf.py /path/to/Qwen3-8B --outfile qwen3-8b-f16.gguf
./build/bin/llama-quantize qwen3-8b-f16.gguf qwen3-8b-q4_k_m.gguf Q4_K_M

# 推理
./build/bin/llama-cli -m qwen3-8b-q4_k_m.gguf -p "你好" -n 256
./build/bin/llama-server -m qwen3-8b-q4_k_m.gguf --port 8080 -c 8192 -ngl 99
```

## 关键参数

| 参数 | 含义 |
| --- | --- |
| `-c / --ctx-size` | 上下文长度（KV Cache 显存主要来源） |
| `-ngl / --n-gpu-layers` | 卸载到 GPU 的层数（显存不够就减小） |
| `-t / --threads` | CPU 线程数 |
| `--parallel` / `-np` | 并发序列数 |
| `--flash-attn` | FlashAttention，降显存提速 |
| `--cache-type-k/v` | KV Cache 量化（q8_0 / q4_0 等） |
| `-fa` / `--no-mmap` | 内存映射与注意力优化 |
| `--host` / `--port` / `--api-key` | 服务化暴露与鉴权 |

## 量化等级速记

| 等级 | 特点 |
| --- | --- |
| Q8_0 | 几乎无损，体积约 FP16 的 55% |
| Q6_K / Q5_K_M | 质量与体积平衡 |
| **Q4_K_M** | 最常用默认，7B 约 4–5 GB |
| Q4_0 / Q3_K / IQ2_XXS | 极致压缩，质量明显下降 |
| IQ 系列 / imatrix | 重要性矩阵加权的更优低比特量化 |

## 与 vLLM / SGLang 的分工

| | llama.cpp | vLLM / SGLang |
| --- | --- | --- |
| 目标 | 本地/端侧/单机低并发 | 数据中心高吞吐多并发 |
| 硬件 | CPU / 消费卡 / 手机 | 数据中心 NVIDIA GPU 集群 |
| 并行 | 单机多卡有限 | TP / PP / EP / 多机 |
| 批处理 | 简单并发 | Continuous Batching / PagedAttention |
| 模型格式 | GGUF | safetensors（HF） |
| 适用 | 隐私、离线、原型、个人 | 线上 API 服务 |

## 注意

- 上下文越长 KV Cache 越吃显存，务必配合 `-c` 与 KV 量化。
- 商用注意上游模型许可证（GGUF 只是转换格式，不改变原模型条款）。
- 量化模型不要用于严肃能力评测。

## 关联

- [04-本地运行与量化](../04-本地运行与量化.md)（量化工具全家桶）
- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md)
- [projects/Ollama.md](Ollama.md) · [projects/vLLM.md](vLLM.md)
