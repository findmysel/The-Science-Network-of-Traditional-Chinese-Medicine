@echo off
REM ==============================================
REM 中医文化科普网络系统 - 项目启动脚本
REM ==============================================

echo.
echo ========================================
echo   中医文化科普网络系统
echo   项目启动向导
echo ========================================
echo.

echo 请按照以下步骤启动项目：
echo.

echo ========================================
echo 第一步：启动MySQL数据库
echo ========================================
echo.
echo 1. 以管理员身份打开一个新的命令提示符窗口
echo    （按Win+X，选择"Windows PowerShell（管理员）"）
echo.
echo 2. 执行以下命令启动MySQL：
echo    cd /d D:\25375\mysql-9.5.0-winx64\bin
echo    mysqld --console
echo.
echo 3. 看到 "ready for connections" 表示MySQL启动成功
echo    保持此窗口打开！
echo.
pause

echo.
echo ========================================
echo 第二步：导入项目数据库（首次运行）
echo ========================================
echo.
echo 如果是首次运行，需要导入数据库：
echo.
echo 1. 打开新的命令提示符窗口
echo.
echo 2. 执行以下命令：
echo    cd /d D:\25375\mysql-9.5.0-winx64\bin
echo    mysql -u root -p ^< "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
echo    mysql -u root -p tcm_science_network ^< "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"
echo.
echo 如果已经导入过，可以跳过此步骤
echo.
pause

echo.
echo ========================================
echo 第三步：启动后端服务
echo ========================================
echo.
echo 即将启动SpringBoot后端服务...
echo 请稍候...
echo.

cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\backend"

REM 检查Maven是否安装
where mvn >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 未找到Maven命令！
    echo 请确保已安装Maven并配置到PATH环境变量
    pause
    exit /b 1
)

echo 正在启动后端服务（端口8080）...
echo.
start "后端服务" cmd /k "mvn spring-boot:run"

echo 后端服务启动中...
echo 请等待看到启动成功提示
echo.
pause

echo.
echo ========================================
echo 第四步：启动前端服务
echo ========================================
echo.

cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\frontend"

REM 检查Node.js是否安装
where node >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 未找到Node.js命令！
    echo 请确保已安装Node.js并配置到PATH环境变量
    pause
    exit /b 1
)

REM 检查是否已安装依赖
if not exist "node_modules" (
    echo 首次运行，正在安装前端依赖...
    echo 这可能需要几分钟时间，请耐心等待...
    echo.
    call npm install
    if %errorLevel% neq 0 (
        echo [错误] 依赖安装失败！
        pause
        exit /b 1
    )
)

echo 正在启动前端服务（端口5173）...
echo.
start "前端服务" cmd /k "npm run dev"

echo.
echo ========================================
echo   所有服务启动完成！
echo ========================================
echo.
echo 服务访问地址：
echo.
echo   前端页面: http://localhost:5173
echo   后端API:  http://localhost:8080/api
echo.
echo 测试账号：
echo   管理员: admin / admin123
echo   普通用户: testuser / 123456
echo.
echo 按任意键在浏览器中打开前端页面...
pause >nul

start http://localhost:5173

echo.
echo ========================================
echo 项目已启动！
echo ========================================
echo.
echo 提示：
echo - 所有服务窗口请保持打开状态
echo - 如需停止，请关闭相应窗口或按Ctrl+C
echo.
pause
