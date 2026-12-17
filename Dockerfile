# Container for the thin stdio MCP bridge (mcp_server.py).
# Zero credentials baked in: all 7 sports-science calculators run with no token;
# athletes optionally pass STRUGGL_API_TOKEN at runtime for personal ledger sync.
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY mcp_server.py struggl_primitives.py ./
CMD ["python", "mcp_server.py"]
