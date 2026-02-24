# n8n Docker 專案 - Railway 部署

這是一個使用 Docker 容器化的 n8n 工作流程自動化專案，可以輕鬆部署到 Railway。

## 功能特色

- 🐳 完整的 Docker 容器化配置
- 🚂 針對 Railway 平台優化
- 🔒 內建基本身份驗證
- 💾 持久化資料儲存
- 🌏 支援時區設定

## 本地開發

### 前置需求

- Docker
- Docker Compose

### 啟動步驟

1. 複製環境變數範例文件：
```bash
cp .env.example .env
```

2. 編輯 `.env` 文件，設定您的配置：
```bash
# 修改預設的使用者名稱和密碼
N8N_BASIC_AUTH_USER=your-username
N8N_BASIC_AUTH_PASSWORD=your-secure-password

# 設定一個隨機的加密金鑰
N8N_ENCRYPTION_KEY=your-random-32-char-string
```

3. 使用 Docker Compose 啟動：
```bash
docker-compose up -d
```

4. 訪問 n8n：
- 本地開發：http://localhost:5678
- 使用您在 `.env` 中設定的帳號密碼登入

## 部署到 Railway

### 方法一：使用 Railway CLI

1. 安裝 Railway CLI：
```bash
npm i -g @railway/cli
```

2. 登入 Railway：
```bash
railway login
```

3. 初始化專案：
```bash
railway init
```

4. 設定環境變數：
```bash
railway variables set N8N_BASIC_AUTH_ACTIVE=true
railway variables set N8N_BASIC_AUTH_USER=your-username
railway variables set N8N_BASIC_AUTH_PASSWORD=your-password
railway variables set N8N_ENCRYPTION_KEY=your-random-key
railway variables set GENERIC_TIMEZONE=Asia/Taipei
```

5. 部署：
```bash
railway up
```

### 方法二：使用 Railway 網頁介面

1. 前往 [Railway](https://railway.app/)
2. 點擊 "New Project"
3. 選擇 "Deploy from GitHub repo"
4. 選擇您的 n8n 專案倉庫
5. Railway 會自動偵測 Dockerfile 並開始建置

#### 設定環境變數

在 Railway 專案的設定中，添加以下環境變數：

```
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=your-username
N8N_BASIC_AUTH_PASSWORD=your-password
N8N_ENCRYPTION_KEY=your-random-encryption-key
GENERIC_TIMEZONE=Asia/Taipei
N8N_HOST=${RAILWAY_PUBLIC_DOMAIN}
N8N_PROTOCOL=https
WEBHOOK_URL=https://${RAILWAY_PUBLIC_DOMAIN}
PORT=5678
```

### 方法三：使用 Railway 按鈕

如果您的專案在 GitHub 上，可以添加一鍵部署按鈕到 README：

```markdown
[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new/template?template=https://github.com/your-username/your-repo)
```

## 重要環境變數說明

| 變數名稱 | 說明 | 必填 |
|---------|------|------|
| `N8N_BASIC_AUTH_ACTIVE` | 啟用基本身份驗證 | 是 |
| `N8N_BASIC_AUTH_USER` | 登入使用者名稱 | 是 |
| `N8N_BASIC_AUTH_PASSWORD` | 登入密碼 | 是 |
| `N8N_ENCRYPTION_KEY` | 資料加密金鑰（至少32字元） | 是 |
| `N8N_HOST` | n8n 主機網址 | 是 |
| `WEBHOOK_URL` | Webhook 網址 | 是 |
| `GENERIC_TIMEZONE` | 時區設定 | 否 |
| `PORT` | 應用程式端口 | 是 |

## 產生加密金鑰

您可以使用以下命令產生一個隨機的加密金鑰：

```bash
# 使用 Node.js
node -e "console.log(require('crypto').randomBytes(32).toString('base64'))"

# 或使用 OpenSSL
openssl rand -base64 32
```

## 資料持久化

專案使用 Docker Volume 來持久化 n8n 的資料：
- Volume 名稱：`n8n_data`
- 掛載路徑：`/data`

在 Railway 上，資料會自動持久化到平台的儲存系統。

## 常見問題

### 1. 部署後無法訪問？

確認以下設定：
- Railway 專案的端口設定為 `5678`
- 環境變數 `PORT=5678` 已設定
- 確認 Railway 已生成公開網域

### 2. Webhook 無法運作？

確認 `WEBHOOK_URL` 環境變數設定正確：
```
WEBHOOK_URL=https://${RAILWAY_PUBLIC_DOMAIN}
```

### 3. 資料遺失？

Railway 提供持久化儲存，但建議定期備份：
- 匯出工作流程（JSON 格式）
- 使用 n8n 的備份功能

## 進階配置

### 連接外部資料庫

預設使用 SQLite，如需使用 PostgreSQL：

```env
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=your-postgres-host
DB_POSTGRESDB_PORT=5432
DB_POSTGRESDB_DATABASE=n8n
DB_POSTGRESDB_USER=your-db-user
DB_POSTGRESDB_PASSWORD=your-db-password
```

### 自訂網域

在 Railway 專案設定中，可以添加自訂網域：
1. Settings → Networking
2. Add Custom Domain
3. 依照指示設定 DNS

## 支援

- [n8n 官方文件](https://docs.n8n.io/)
- [Railway 文件](https://docs.railway.app/)
- [Docker 文件](https://docs.docker.com/)

## 授權

此專案配置為範例，n8n 本身遵循 [Apache 2.0 授權](https://github.com/n8n-io/n8n/blob/master/LICENSE.md)。
