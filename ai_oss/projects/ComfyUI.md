# ComfyUI

https://www.comfy.org/ · https://github.com/comfyanonymous/ComfyUI

一句话：**节点式（图/DAG）AI 生成工作流引擎**，SD / SDXL / FLUX / 视频模型的事实标准操作台，插件生态最丰富，GPL-3.0。

## 为什么是节点式

传统 WebUI（AUTOMATIC1111）是「表单 + 按钮」，ComfyUI 把生成过程拆成可连线的节点：

```
Load Checkpoint ─┬→ CLIP Text Encode(prompt) ─┐
                 ├→ CLIP Text Encode(negative)├→ KSampler(diffusion) → VAE Decode → Save Image
                 └→ Empty Latent Image ───────┘
```

价值：**可复现、可复用、可组合、可调试**——工作流连同参数能保存为 JSON/图片元数据分享；ControlNet、LoRA、IP-Adapter、抠图、超分、视频插帧都只是往图里加节点。

## 核心概念

| 概念 | 说明 |
| --- | --- |
| Checkpoint / Diffusion Model | 基座模型（SD1.5 / SDXL / FLUX / Wan / HunyuanVideo…） |
| CLIP / Text Encoder / T5 | 文本编码器（FLUX 用 CLIP + T5） |
| VAE | 潜空间 ↔ 像素编解码 |
| Latent | 潜空间张量，KSampler 在其中去噪 |
| KSampler | 采样器 + 调度器 + steps + CFG + seed（核心去噪循环） |
| LoRA / ControlNet / IP-Adapter | 风格 / 结构条件 / 主体保持的注入节点 |
| Workflow | 整张图，可导出为 JSON，或嵌在生成 PNG 的元数据里 |

## 生态

| 组件 | 说明 |
| --- | --- |
| **ComfyUI-Manager** | 安装/管理自定义节点、模型、依赖（必备） |
| 自定义节点 | ControlNet 辅助（OpenPose / Depth / Canny）、AnimateDiff、VideoHelperSuite、Impact Pack、IPAdapter、FaceDetailer、Rembg、区域提示词… |
| 模型格式 | safetensors / GGUF 量化（ComfyUI-GGUF）/ FP8，消费卡可跑 FLUX / 视频模型 |
| 后端 | PyTorch + CUDA / ROCm / Metal / CPU（xformers / pytorch attention / FlashAttention） |
| 桌面版 | ComfyUI Desktop（官方安装包，自动管环境） |
| API | 内置 HTTP/WebSocket API，可把工作流当服务编排进业务 |
| 社区 | comfy.org、Civitai / Hugging Face 上的工作流分享 |

## 快速上手

```bash
git clone https://github.com/comfyanonymous/ComfyUI && cd ComfyUI
pip install -r requirements.txt
# 把 SDXL / FLUX 的 .safetensors 放到 models/checkpoints/
python main.py --listen 0.0.0.0 --port 8188
# 浏览器 http://localhost:8188
```

生产化：用 `/prompt` API 提交导出的 workflow JSON，配合队列与 GPU 池做批量出图。

## 与同类对比

| 工具 | 定位 |
| --- | --- |
| **ComfyUI** | 节点式、最灵活、插件最多、可服务化；学习曲线较陡 |
| AUTOMATIC1111 WebUI | 表单式、上手快、老插件多；复杂流程难复用 |
| Fooocus | 极简出图，几乎没有参数 |
| InvokeAI | 专业画布 / 工作流，UI 更产品化 |
| Diffusers | 代码库（HF），自己写 pipeline |
| 商业：Midjourney / 即梦 / 可灵 | 闭源托管 |

## 注意

- **许可证 GPL-3.0**：若把 ComfyUI 集成进对外服务，注意 GPL 传染与源码义务；模型权重另有各自条款（FLUX-dev 非商用、SD OpenRAIL 等）。
- 显存是主要瓶颈：用 FP8 / GGUF 量化、模型卸载（--lowvram / --medvram）、分块 VAE 解码。
- 自定义节点来自第三方，装之前看权限与网络行为（有供应链风险）。
- 工作流里的绝对路径、模型名要随环境调整。

## 关联

- [12-多模态语音图像视频](../12-多模态语音图像视频.md)（图像/视频生成全家桶）
- [04-本地运行与量化](../04-本地运行与量化.md)（GGUF / FP8 量化）
- [projects/Open-WebUI.md](Open-WebUI.md)（Open WebUI 可接 ComfyUI 出图）
