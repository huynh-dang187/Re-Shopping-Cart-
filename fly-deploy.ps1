# Fly.io Deployment Helper Script
# Chạy script này để deploy nhanh lên Fly.io

Write-Host "🚀 Fly.io Deployment Helper" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Kiểm tra Fly CLI đã cài chưa
Write-Host "📋 Checking Fly CLI..." -ForegroundColor Yellow
try {
    $flyVersion = fly version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Fly CLI is installed: $flyVersion" -ForegroundColor Green
    } else {
        Write-Host "❌ Fly CLI not found. Please install it first:" -ForegroundColor Red
        Write-Host "   iwr https://fly.io/install.ps1 -useb | iex" -ForegroundColor Yellow
        exit 1
    }
} catch {
    Write-Host "❌ Fly CLI not found. Please install it first:" -ForegroundColor Red
    Write-Host "   iwr https://fly.io/install.ps1 -useb | iex" -ForegroundColor Yellow
    exit 1
}

Write-Host ""

# Menu
Write-Host "Chọn hành động:" -ForegroundColor Cyan
Write-Host "1. Deploy app (build và deploy)" -ForegroundColor White
Write-Host "2. Xem logs" -ForegroundColor White
Write-Host "3. Xem status" -ForegroundColor White
Write-Host "4. Set environment variables" -ForegroundColor White
Write-Host "5. Restart app" -ForegroundColor White
Write-Host "6. Xem info" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Nhập số (1-6)"

switch ($choice) {
    "1" {
        Write-Host "🚀 Deploying app..." -ForegroundColor Yellow
        fly deploy
    }
    "2" {
        Write-Host "📋 Viewing logs..." -ForegroundColor Yellow
        fly logs
    }
    "3" {
        Write-Host "📊 Checking status..." -ForegroundColor Yellow
        fly status
    }
    "4" {
        Write-Host "⚙️ Setting environment variables..." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Nhập các giá trị (Enter để bỏ qua):" -ForegroundColor Cyan
        
        $dbUrl = Read-Host "DB_URL"
        if ($dbUrl) { fly secrets set DB_URL=$dbUrl }
        
        $dbUser = Read-Host "DB_USERNAME"
        if ($dbUser) { fly secrets set DB_USERNAME=$dbUser }
        
        $dbPass = Read-Host "DB_PASSWORD"
        if ($dbPass) { fly secrets set DB_PASSWORD=$dbPass }
        
        Write-Host "✅ Environment variables set!" -ForegroundColor Green
    }
    "5" {
        Write-Host "🔄 Restarting app..." -ForegroundColor Yellow
        fly apps restart re-shopping-cart-web-app
    }
    "6" {
        Write-Host "ℹ️ App information:" -ForegroundColor Yellow
        fly info
    }
    default {
        Write-Host "❌ Invalid choice!" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "✅ Done!" -ForegroundColor Green
