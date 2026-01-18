# 🚀 Quick Start - Deploy lên Fly.io

## ⚡ 5 Bước Nhanh

### 1️⃣ Cài Fly CLI
```powershell
iwr https://fly.io/install.ps1 -useb | iex
```

### 2️⃣ Đăng nhập
```powershell
fly auth login
```

### 3️⃣ Set Environment Variables
```powershell
fly secrets set DB_URL="jdbc:mysql://YOUR_HOST:PORT/DB_NAME?useSSL=true&serverTimezone=UTC"
fly secrets set DB_USERNAME="your-username"
fly secrets set DB_PASSWORD="your-password"
fly secrets set SPRING_PROFILES_ACTIVE=prod
```

### 4️⃣ Deploy
```powershell
fly deploy
```

### 5️⃣ Mở app
URL: `https://re-shopping-cart-web-app.fly.dev`

---

## 📝 Chi tiết đầy đủ

Xem file **DEPLOY_FLY.md** để có hướng dẫn chi tiết từng bước.

---

## 🛠️ Script Helper

Chạy script PowerShell để deploy dễ dàng hơn:
```powershell
.\fly-deploy.ps1
```

---

## ❓ Cần giúp đỡ?

- Xem logs: `fly logs`
- Xem status: `fly status`
- Xem info: `fly info`
