FROM n8nio/n8n:latest

# 設定環境變數
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https

# 暴露端口
EXPOSE 5678

# 使用官方鏡像預設的啟動命令
# 不需要覆蓋 CMD，使用原始鏡像的 entrypoint
