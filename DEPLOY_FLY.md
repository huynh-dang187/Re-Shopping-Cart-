# Hướng dẫn Deploy lên Fly.io - Step by Step

## 📋 Yêu cầu trước khi bắt đầu

1. ✅ Tài khoản GitHub (đã có)
2. ✅ Tài khoản Fly.io (sẽ tạo ở bước 1)
3. ✅ Aiven MySQL database (đã có)
4. ✅ Dockerfile đã được tạo (đã có)

---

## 🚀 BƯỚC 1: Tạo tài khoản Fly.io

### 1.1. Truy cập website
- Mở trình duyệt và vào: **https://fly.io**
- Click **Sign Up** hoặc **Get Started**

### 1.2. Đăng ký tài khoản
- Chọn **Sign up with GitHub** (khuyến nghị)
- Hoặc đăng ký bằng email
- Xác nhận email nếu cần

### 1.3. Xác nhận tài khoản
- Fly.io sẽ gửi email xác nhận
- Click link trong email để kích hoạt

---

## 🛠️ BƯỚC 2: Cài đặt Fly CLI

### 2.1. Windows (PowerShell)
Mở PowerShell với quyền Administrator và chạy:

```powershell
# Tải và cài đặt Fly CLI
iwr https://fly.io/install.ps1 -useb | iex
```

### 2.2. Kiểm tra cài đặt
```powershell
fly version
```

Nếu hiển thị version number → ✅ Thành công!

### 2.3. Đăng nhập vào Fly.io
```powershell
fly auth login
```

- Mở trình duyệt và đăng nhập
- Hoặc dùng token nếu có

---

## 📦 BƯỚC 3: Khởi tạo ứng dụng trên Fly.io

### 3.1. Mở terminal trong thư mục project
```powershell
cd D:\Nam_3\KiKei\re-shopping-cart-website
```

### 3.2. Khởi tạo app (nếu chưa có fly.toml)
```powershell
fly launch
```

**Lưu ý:** Nếu đã có file `fly.toml`, bỏ qua bước này.

Khi chạy `fly launch`, bạn sẽ được hỏi:
- **App name?** → Nhấn Enter để dùng tên mặc định hoặc đặt tên mới
- **Select region:** → Chọn `sin` (Singapore) - gần Việt Nam nhất
- **Postgres?** → Chọn `No` (vì bạn dùng Aiven MySQL)
- **Redis?** → Chọn `No`
- **Deploy now?** → Chọn `No` (chúng ta sẽ deploy sau khi config xong)

---

## ⚙️ BƯỚC 4: Cấu hình Environment Variables

### 4.1. Lấy thông tin Aiven MySQL
Bạn cần có:
- **DB_URL**: Connection string từ Aiven
- **DB_USERNAME**: Username từ Aiven
- **DB_PASSWORD**: Password từ Aiven

### 4.2. Set environment variables trên Fly.io

Chạy các lệnh sau (thay thế giá trị bằng thông tin thực của bạn):

```powershell
# Set Spring profile
fly secrets set SPRING_PROFILES_ACTIVE=prod

# Set database URL (thay YOUR_AIVEN_HOST, YOUR_PORT, YOUR_DB_NAME)
fly secrets set DB_URL="jdbc:mysql://YOUR_AIVEN_HOST:YOUR_PORT/YOUR_DB_NAME?useSSL=true&allowPublicKeyRetrieval=true&serverTimezone=UTC"

# Set database username
fly secrets set DB_USERNAME="your-aiven-username"

# Set database password
fly secrets set DB_PASSWORD="your-aiven-password"

# Set server port
fly secrets set SERVER_PORT=8080

# Set Hibernate config
fly secrets set HIBERNATE_DDL_AUTO=none
fly secrets set HIBERNATE_SHOW_SQL=false
fly secrets set HIBERNATE_FORMAT_SQL=false

# Set Thymeleaf cache
fly secrets set THYMELEAF_CACHE=true
```

**Ví dụ cụ thể:**
```powershell
fly secrets set DB_URL="jdbc:mysql://my-db.a.aivencloud.com:12345/defaultdb?useSSL=true&allowPublicKeyRetrieval=true&serverTimezone=UTC"
fly secrets set DB_USERNAME="avnadmin"
fly secrets set DB_PASSWORD="your-password-here"
```

### 4.3. Kiểm tra secrets đã set
```powershell
fly secrets list
```

---

## 🐳 BƯỚC 5: Deploy ứng dụng

### 5.1. Deploy lần đầu
```powershell
fly deploy
```

Lệnh này sẽ:
- Build Docker image
- Push lên Fly.io
- Deploy và start app

### 5.2. Theo dõi quá trình deploy
Bạn sẽ thấy log trong terminal. Đợi đến khi thấy:
```
✓ Image deployed
✓ App is running
```

### 5.3. Kiểm tra status
```powershell
fly status
```

### 5.4. Xem logs
```powershell
fly logs
```

---

## 🌐 BƯỚC 6: Lấy URL và kiểm tra

### 6.1. Lấy URL của app
```powershell
fly info
```

Hoặc xem trên dashboard: https://fly.io/dashboard

URL sẽ có dạng: `https://re-shopping-cart-web-app.fly.dev`

### 6.2. Mở trình duyệt và test
- Mở URL trong trình duyệt
- Kiểm tra xem app có chạy không

### 6.3. Nếu có lỗi, xem logs
```powershell
fly logs
```

---

## 🔄 BƯỚC 7: Cập nhật app (khi có thay đổi code)

Mỗi khi bạn push code mới lên GitHub và muốn deploy:

```powershell
# Pull code mới nhất
git pull

# Deploy lại
fly deploy
```

---

## 🛠️ Các lệnh hữu ích khác

### Xem thông tin app
```powershell
fly info
```

### Xem logs real-time
```powershell
fly logs
```

### Xem metrics
```powershell
fly metrics
```

### Restart app
```powershell
fly apps restart re-shopping-cart-web-app
```

### Scale app (nếu cần)
```powershell
fly scale count 1
```

### Xem danh sách machines
```powershell
fly machines list
```

### SSH vào machine (nếu cần debug)
```powershell
fly ssh console
```

---

## ❌ Xử lý lỗi thường gặp

### Lỗi 1: "Authentication required"
```powershell
fly auth login
```

### Lỗi 2: "Database connection failed"
- Kiểm tra lại DB_URL, DB_USERNAME, DB_PASSWORD
- Đảm bảo Aiven MySQL cho phép kết nối từ IP của Fly.io
- Kiểm tra firewall settings trên Aiven

### Lỗi 3: "Port already in use"
- Kiểm tra file `fly.toml` - port phải là 8080
- Kiểm tra `application.yaml` - SERVER_PORT=8080

### Lỗi 4: "Out of memory"
- Tăng memory trong `fly.toml`:
```toml
[[vm]]
  memory_mb = 512  # Tăng từ 256 lên 512
```

### Lỗi 5: "Build failed"
- Kiểm tra Dockerfile có đúng không
- Xem logs chi tiết: `fly logs`

---

## 📊 Free Tier Limits

Fly.io free tier cho phép:
- ✅ 3 shared-cpu-1x VMs (256MB RAM mỗi VM)
- ✅ 160GB outbound data transfer
- ✅ 3GB persistent volume storage
- ✅ App không bị sleep (luôn chạy)

**Lưu ý:** Nếu vượt quá, bạn sẽ được thông báo và có thể upgrade.

---

## 🎉 Hoàn thành!

Nếu mọi thứ OK, bạn sẽ có:
- ✅ App chạy trên: `https://re-shopping-cart-web-app.fly.dev`
- ✅ App luôn online (không sleep)
- ✅ SSL tự động
- ✅ Logs và monitoring

**Chúc bạn deploy thành công! 🚀**
