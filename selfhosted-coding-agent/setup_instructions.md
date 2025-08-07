# Self‑Hosted Coding Agent — Setup Instructions

Run **`selfhosted-coding-agent/llm_server.ipynb`** and expose an **OpenAI‑compatible** endpoint powered by **Qwen 2.5‑Coder‑3B**, **vLLM**, **FastAPI**, and **ngrok**.

---

## 1 · Hardware & OS Matrix

| GPU | VRAM | Safe `max_model_len` | Tested OS |
|-----|------|----------------------|-----------|
| RTX 4080 | 16 GB | 16 k | Windows 10 · Ubuntu 22.04 · WSL 2 |
| Tesla T4 | 16 GB | 12 k | Ubuntu 22.04 · Colab |
| RTX 2080 | 8 GB | 4 k | Windows 10 |

---

## 2 · Prerequisites

| Component | Version / note |
|-----------|----------------|
| NVIDIA Driver | ≥ 552.xx (Win) / 550.xx (Linux) |
| CUDA | 12.1 runtime |
| Python | 3.10 |
| Git | latest |
| ngrok | free token |

Windows users also need **Visual C++ Build Tools**.

---

## 3 · Environment Setup

```bash
git clone https://github.com/shurutech/reboot.git
cd reboot/selfhosted-coding-agent

conda create -n qwen python=3.10 -y
conda activate qwen

pip install torch==2.3.0+cu121 torchvision --index-url https://download.pytorch.org/whl/cu121

pip install vllm==0.4.2 fastapi uvicorn[standard] pyngrok nest-asyncio \
           transformers==4.43.0 tiktoken jupyterlab

# optional: pre‑download weights
python - <<'PY'
from transformers import AutoModelForCausalLM
AutoModelForCausalLM.from_pretrained("Qwen/Qwen2.5-Coder-3B-Instruct", trust_remote_code=True)
PY
```

---

## 4 · Launch Notebook

Go to the FIXME on Cell 5,
```python
    # FIXME: Replace with your actual ngrok auth token
    ngrok.set_auth_token("YOUR_NGROK_AUTHTOKEN_HERE")
```
and replace with your Ngrok auth token from https://dashboard.ngrok.com/get-started/your-authtoken

Run cells in **`llm_server.ipynb`** until you see  
`Public URL: https://abcd.ngrok-free.app`.

---

## 5 · Quick Test

Linux / macOS:

```bash
export HOST=abcd.ngrok-free.app
curl -X POST "https://${HOST}/v1/chat/completions" \
     -H "Content-Type: application/json" \
     -d '{"model":"Qwen/Qwen2.5-Coder-3B-Instruct","messages":[{"role":"user","content":"hello"}]}'
```

PowerShell:

```bat
set HOST=abcd.ngrok-free.app
curl -Method POST "https://%HOST%/v1/chat/completions" ^
     -H "Content-Type: application/json" ^
     --data "{"model":"Qwen/Qwen2.5-Coder-3B-Instruct","messages":[{"role":"user","content":"hello"}]}"
```

---

## 6 · VS Code (Roo Code / CLine)

| Field | Value |
|-------|-------|
| Provider | OpenAI Compatible |
| Base URL | `https://abcd.ngrok-free.app/v1` *(Turn on legacy mode)* |
| Context Window | As per the notebook, use 8192 bytes. This can be adjusted in the notebook and the AI Agent for larger GPUs. Check common issue #1 |
| API key | any placeholder |
| Model | `Qwen/Qwen2.5-Coder-3B-Instruct` |

---

## 7 · Common Issues

| Error | Fix |
|-------|--------|
| 500: Generation failed: The decoder prompt (length X) is longer than the maximum model length of Y. Make sure that `max_model_len` is no smaller than the number of text tokens | Set `max_model_len` to a number as high as the GPU can realistically support |
| CUDA OOM | Lower `max_model_len` |
| ngrok 502 tunnel expired | Rerun from the tunnel cell (or after cell 3) |

---

*Created 2025-08-07 by Ash <ashutosh.verma@shurutech.com>*