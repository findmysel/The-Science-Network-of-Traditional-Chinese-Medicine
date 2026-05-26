@echo off
chcp 65001 >nul
echo ========================================
echo   中医文化科普网络系统 - 前端启动
echo ========================================
echo.

cd /d "%~dp0frontend"

echo [1/3] 检查环境...
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到Node.js环境，请先安装Node.js
    pause
    exit /b 1
)

npm -v >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到npm，请先安装Node.js
    pause
    exit /b 1
)

echo ✓ Node.js环境正常
echo ✓ npm环境正常
echo.

echo [2/3] 检查依赖...
if not exist "node_modules" (
    echo 首次运行，正在安装依赖...
    echo 这可能需要几分钟时间，请耐心等待...
    echo.
    npm install
    if %errorlevel% neq 0 (
        echo.
        echo ❌ 依赖安装失败，尝试使用国内镜像...
        npm install --registry=https://registry.npmmirror.com
    )
) else (
    echo ✓ 依赖已安装
)

echo.
echo [3/3] 启动前端服务...
echo 启动中，请稍候...
echo.
npm run dev

pause
