@echo off
REM ==============================================
REM MySQL 9.5.0 快速初始化脚本
REM 中医文化科普网络系统
REM ==============================================

echo.
echo ========================================
echo   MySQL 9.5.0 快速初始化脚本
echo   中医文化科普网络系统
echo ========================================
echo.

REM 检查是否以管理员权限运行
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 请以管理员身份运行此脚本！
    echo 右键点击此文件，选择"以管理员身份运行"
    pause
    exit /b 1
)

echo [1/7] 检查MySQL安装路径...
set MYSQL_HOME=D:\25375\mysql-9.5.0-winx64
set MYSQL_BIN=%MYSQL_HOME%\bin
set PROJECT_DIR=%~dp0

if not exist "%MYSQL_BIN%\mysql.exe" (
    echo [错误] 未找到MySQL 9.5.0安装目录: %MYSQL_HOME%
    echo 请修改此脚本中的 MYSQL_HOME 变量为您的MySQL安装路径
    pause
    exit /b 1
)
echo [成功] MySQL路径: %MYSQL_HOME%
echo.

echo [2/7] 复制配置文件...
if exist "%PROJECT_DIR%my-mysql95.ini" (
    copy "%PROJECT_DIR%my-mysql95.ini" "%MYSQL_HOME%\my.ini" >nul 2>&1
    if %errorLevel% equ 0 (
        echo [成功] 配置文件已复制到 %MYSQL_HOME%\my.ini
    ) else (
        echo [警告] 无法复制配置文件，请手动复制
    )
) else (
    echo [警告] 未找到 my-mysql95.ini 配置文件
)
echo.

echo [3/7] 检查数据目录...
if not exist "%MYSQL_HOME%\data" (
    echo [提示] 数据目录不存在，将进行初始化...
    echo [重要] 请记录屏幕上显示的临时root密码！
    echo.
    pause

    cd /d "%MYSQL_BIN%"
    mysqld --initialize --console

    if %errorLevel% neq 0 (
        echo [错误] MySQL初始化失败！
        pause
        exit /b 1
    )
    echo.
    echo [成功] MySQL数据目录初始化完成
    echo [重要] 请记录上面显示的临时root密码！
    echo.
    pause
) else (
    echo [成功] 数据目录已存在
)
echo.

echo [4/7] 检查MySQL服务...
sc query MySQL95 >nul 2>&1
if %errorLevel% neq 0 (
    echo [提示] MySQL95服务未安装，正在安装...
    cd /d "%MYSQL_BIN%"
    mysqld --install MySQL95 --defaults-file="%MYSQL_HOME%\my.ini"

    if %errorLevel% equ 0 (
        echo [成功] MySQL95服务安装成功
    ) else (
        echo [错误] MySQL95服务安装失败
        pause
        exit /b 1
    )
) else (
    echo [成功] MySQL95服务已安装
)
echo.

echo [5/7] 启动MySQL服务...
sc query MySQL95 | findstr "RUNNING" >nul 2>&1
if %errorLevel% neq 0 (
    net start MySQL95
    if %errorLevel% equ 0 (
        echo [成功] MySQL95服务启动成功
    ) else (
        echo [错误] MySQL95服务启动失败
        echo 请查看错误日志: %MYSQL_HOME%\data\mysql_error.log
        pause
        exit /b 1
    )
) else (
    echo [成功] MySQL95服务已在运行
)
echo.

echo [6/7] 等待MySQL服务完全启动...
timeout /t 3 /nobreak >nul
echo [成功] MySQL服务已就绪
echo.

echo [7/7] 下一步操作提示
echo.
echo ========================================
echo   初始化完成！
echo ========================================
echo.
echo 现在您需要手动完成以下步骤：
echo.
echo 1. 使用临时密码登录MySQL：
echo    cd /d %MYSQL_BIN%
echo    mysql -u root -p
echo.
echo 2. 修改root密码（在MySQL命令行中执行）：
echo    ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';
echo    FLUSH PRIVILEGES;
echo    exit;
echo.
echo 3. 导入项目数据库：
echo    cd /d %MYSQL_BIN%
echo    mysql -u root -p ^< "%PROJECT_DIR%sql\init.sql"
echo    mysql -u root -p tcm_science_network ^< "%PROJECT_DIR%sql\sample_data.sql"
echo.
echo 4. 验证数据导入：
echo    mysql -u root -p -e "USE tcm_science_network; SELECT COUNT(*) FROM herb;"
echo.
echo ========================================
echo.
echo 详细说明请查看以下文档：
echo - MYSQL95_SETUP.md      （完整安装指南）
echo - MYSQL95_COMMANDS.md   （命令速查手册）
echo - QUICKSTART.md          （项目快速启动）
echo.
echo ========================================
echo.

pause
