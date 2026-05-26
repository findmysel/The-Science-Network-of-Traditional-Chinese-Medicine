@echo off
REM MySQL 9.5.0 强制权限修复脚本（需管理员）

echo ========================================
echo MySQL 9.5.0 强制权限修复
echo ========================================
echo.

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 请以管理员身份运行！
    pause
    exit /b 1
)

set MYSQL_HOME=D:\25375\mysql-9.5.0-winx64

echo [1/6] 停止所有MySQL进程...
taskkill /F /IM mysqld.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo [完成]
echo.

echo [2/6] 完全删除旧数据目录...
if exist "%MYSQL_HOME%\data" (
    echo 正在删除 %MYSQL_HOME%\data ...
    rd /s /q "%MYSQL_HOME%\data"
    echo [完成]
) else (
    echo [跳过] 数据目录不存在
)
echo.

echo [3/6] 创建新的数据目录...
mkdir "%MYSQL_HOME%\data"
echo [完成]
echo.

echo [4/6] 设置完全权限...
icacls "%MYSQL_HOME%\data" /grant Everyone:(OI)(CI)F /T
icacls "%MYSQL_HOME%\data" /grant %USERNAME%:(OI)(CI)F /T
attrib -r "%MYSQL_HOME%\data" /s /d
echo [完成]
echo.

echo [5/6] 初始化MySQL（请记录临时密码！）...
echo ----------------------------------------
cd /d "%MYSQL_HOME%\bin"
mysqld --initialize --console
echo ----------------------------------------
echo.
if %errorLevel% neq 0 (
    echo [错误] 初始化失败！
    pause
    exit /b 1
)
echo [完成]
echo.

echo [6/6] 再次确认权限...
icacls "%MYSQL_HOME%\data" /grant Everyone:(OI)(CI)F /T
echo [完成]
echo.

echo ========================================
echo 修复完成！
echo ========================================
echo.
echo 重要提示：
echo 1. 临时root密码显示在上方（格式: root@localhost: xxxxxx）
echo 2. 请立即记录此密码！
echo.
echo 现在请尝试启动MySQL：
echo cd /d D:\25375\mysql-9.5.0-winx64\bin
echo mysqld --console
echo.
pause
