@echo off
REM === Making a POST request to our self-hosted LLM running the Qwen coding model ===

set NGROK_HOSTNAME=YOUR_NGROK_TUNNEL_SUBDOMAIN_HERE

curl -X POST "https://%NGROK_HOSTNAME%.ngrok-free.app/v1/chat/completions" ^
     -H "Content-Type: application/json" ^
     --data "{\"model\":\"Qwen/Qwen2.5-Coder-3B-Instruct\",\"messages\":[{\"role\":\"user\",\"content\":\"explain how react and angular are different in less than 50 words\"}]}"
