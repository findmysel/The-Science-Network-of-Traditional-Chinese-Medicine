@echo off
chcp 65001 >nul
echo ========================================
echo   中医文化科普网络系统 - 数据库初始化
echo ========================================
echo.

cd /d "%~dp0"

echo [1/3] 检查MySQL环境...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ 错误: 未检测到MySQL，请先安装MySQL 8.0.39
    pause
    exit /b 1
)
echo ✓ MySQL环境正常
echo.

echo [2/3] 连接MySQL并初始化数据库...
echo 请输入MySQL root密码（默认：123456）
echo.

set /p password=密码:
if "%password%"=="" set password=123456

echo.
echo 正在初始化数据库结构...
mysql -u root -p%password% < "sql\init_final.sql"
if %errorlevel% neq 0 (
    echo ❌ 数据库结构初始化失败
    echo 请检查：
    echo 1. MySQL服务是否启动
    echo 2. root密码是否正确
    echo 3. SQL文件是否存在
    pause
    exit /b 1
)
echo ✓ 数据库结构初始化成功

echo.
echo [3/3] 导入示例数据...
mysql -u root -p%password% < "sql\sample_data_final.sql"
if %errorlevel% neq 0 (
    echo ❌ 示例数据导入失败
    pause
    exit /b 1
)
echo ✓ 示例数据导入成功

echo.
echo ========================================
echo   ✓ 数据库初始化完成！
echo ========================================
echo.
echo 数据库名称: tcm_science_network
echo 已创建的表:
echo   - user (用户表)
echo   - herb (药材表)
echo   - prescription (方剂表)
echo   - article (文章表)
echo   - collection (收藏表)
echo.
echo 测试账号:
echo   管理员: admin / admin123
echo   用户: testuser / 123456
echo.
echo 现在可以启动后端和前端了！
echo.
pause
