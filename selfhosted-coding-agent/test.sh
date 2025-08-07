#!/usr/bin/env bash
# === Making a POST request to our self-hosted Qwen coder LLM ===

# Either export this beforehand (export NGROK_HOSTNAME=714f86d92f2c)
# or edit the fallback value below:
NGROK_HOSTNAME="${NGROK_HOSTNAME:-YOUR_NGROK_TUNNEL_SUBDOMAIN_HERE}"

curl -X POST "https://${NGROK_HOSTNAME}.ngrok-free.app/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -d '{"model":"Qwen/Qwen2.5-Coder-3B-Instruct","messages":[{"role":"user","content":"explain how react and angular are different in less than 50 words"}]}'

# Run the exported schellscript via:
#```bash
#    export NGROK_HOSTNAME=YOUR_TUNNEL_ID   # Your fresh tunnel ID
#    ./test.sh                              # or bash test_qwen.sh
#
#```
#