@echo off
REM MySQL数据目录权限修复脚本
REM 需要以管理员身份运行

echo ========================================
echo MySQL 9.5.0 数据目录权限修复
echo ========================================
echo.

REM 检查管理员权限
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [错误] 请以管理员身份运行此脚本！
    echo 右键点击此文件，选择"以管理员身份运行"
    pause
    exit /b 1
)

echo [1/4] 停止MySQL进程...
taskkill /F /IM mysqld.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo [成功] MySQL进程已停止
echo.

echo [2/4] 备份现有数据目录...
set MYSQL_HOME=D:\25375\mysql-9.5.0-winx64
set BACKUP_DIR=%MYSQL_HOME%\data_backup_%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set BACKUP_DIR=%BACKUP_DIR: =0%

if exist "%MYSQL_HOME%\data" (
    move "%MYSQL_HOME%\data" "%BACKUP_DIR%" >nul 2>&1
    if %errorLevel% equ 0 (
        echo [成功] 数据已备份到: %BACKUP_DIR%
    ) else (
        echo [警告] 无法备份数据目录
    )
) else (
    echo [提示] 数据目录不存在，跳过备份
)
echo.

echo [3/4] 重新初始化MySQL数据目录...
echo [重要] 请记录屏幕上显示的临时root密码！
echo.
pause

cd /d "%MYSQL_HOME%\bin"
mysqld --initialize --console

if %errorLevel% neq 0 (
    echo.
    echo [错误] MySQL初始化失败！
    echo 请检查错误信息
    pause
    exit /b 1
)

echo.
echo [成功] MySQL数据目录初始化完成
echo.

echo [4/4] 设置数据目录权限...
icacls "%MYSQL_HOME%\data" /grant Everyone:(OI)(CI)F /T >nul 2>&1
if %errorLevel% equ 0 (
    echo [成功] 数据目录权限已设置
) else (
    echo [警告] 无法自动设置权限，可能需要手动设置
)
echo.

echo ========================================
echo 修复完成！
echo ========================================
echo.
echo 重要提示：
echo 1. 临时root密码已显示在上方，格式类似: root@localhost: xY4#kL9@pQm
echo 2. 请记录此密码！
echo.
echo 下一步操作：
echo 1. 启动MySQL服务:
echo    cd /d D:\25375\mysql-9.5.0-winx64\bin
echo    mysqld --console
echo.
echo 2. 使用临时密码登录并修改密码:
echo    mysql -u root -p
echo    ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';
echo    FLUSH PRIVILEGES;
echo    exit;
echo.
echo 3. 导入项目数据库
echo.
pause
