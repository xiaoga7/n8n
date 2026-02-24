FROM n8nio/n8n:latest

# 設定工作目錄
WORKDIR /data

# 設定環境變數
ENV N8N_PORT=5678
ENV N8N_PROTOCOL=https
ENV WEBHOOK_URL=${WEBHOOK_URL}
ENV N8N_HOST=${N8N_HOST}

# 暴露端口
EXPOSE 5678

# 啟動 n8n
CMD ["n8n"]
