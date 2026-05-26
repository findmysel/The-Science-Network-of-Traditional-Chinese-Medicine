@echo off
chcp 65001 >nul
echo ========================================
echo   中医文化科普网络系统 - 后端启动
echo ========================================
echo.

cd /d "%~dp0backend"

echo [1/2] 检查环境...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到Java环境，请先安装JDK 17或21
    pause
    exit /b 1
)

mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到Maven，请先安装Maven
    pause
    exit /b 1
)

echo ✓ Java环境正常
echo ✓ Maven环境正常
echo.

echo [2/2] 启动后端服务...
echo 启动中，请稍候...
echo.
mvn spring-boot:run

pause
