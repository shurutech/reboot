# Locally-Running Self‑Hosted Coding LLM – PoC

Version 0.1.0

This repo contains a Jupyter/Colab notebook that launches **Qwen 2.5‑Coder‑3B** locally, exposes it as an OpenAI‑compatible FastAPI server, and tunnels the endpoint through **Ngrok** so you can connect from VS Code extensions (Roo Code, CLine, etc.).

## Quick Start

1. Clone the repo  
   ```bash
   git clone https://github.com/shurutech/reboot.git
   cd reboot/selfhosted-coding-agent
   ```

2. Open the notebook  
   `llm_server.ipynb` and run all cells.

3. Copy the public Ngrok URL printed by the notebook (including `/v1`) into your IDE extension’s **Base URL** field.

## License
[MIT](LICENSE)

---
Readme.md created 2025-08-07 by Ash <ashutosh.verma@shurutech.com>
