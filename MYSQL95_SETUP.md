# MySQL 9.5.0 初始化和启动指南

## 📍 您的MySQL 9.5.0安装位置
- **安装目录**: `D:\25375\mysql-9.5.0-winx64`
- **数据目录**: `D:\25375\mysql-9.5.0-winx64\data`
- **配置文件**: `my-mysql95.ini` (已在项目目录生成)

---

## 🚀 第一步：初始化MySQL数据目录

### 1.1 以管理员身份打开命令提示符（CMD）
- 按 `Win + X`，选择"Windows PowerShell（管理员）"或"命令提示符（管理员）"

### 1.2 切换到MySQL的bin目录
```cmd
cd /d D:\25375\mysql-9.5.0-winx64\bin
```

### 1.3 复制配置文件（如果还没有my.ini）
```cmd
copy "D:\Projects\The Science Network of Traditional Chinese Medicine\my-mysql95.ini" "D:\25375\mysql-9.5.0-winx64\my.ini"
```

### 1.4 初始化MySQL（生成临时root密码）
```cmd
mysqld --initialize --console
```

**重要**: 记下输出中的临时root密码，格式类似：
```
[Note] A temporary password is generated for root@localhost: xY4#kL9@pQm
```

---

## 🔧 第二步：安装并启动MySQL服务

### 2.1 安装MySQL服务（以管理员身份）
```cmd
mysqld --install MySQL95 --defaults-file="D:\25375\mysql-9.5.0-winx64\my.ini"
```

### 2.2 启动MySQL服务
```cmd
net start MySQL95
```

---

## 🔑 第三步：修改root密码

### 3.1 使用临时密码登录
```cmd
mysql -u root -p
```
输入刚才记下的临时密码

### 3.2 修改root密码（MySQL 9.5.0语法）
```sql
-- 方式1：使用ALTER USER命令（推荐）
ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';

-- 方式2：使用SET PASSWORD命令
SET PASSWORD FOR 'root'@'localhost' = 'root';

-- 刷新权限
FLUSH PRIVILEGES;

-- 退出
exit;
```

---

## 📊 第四步：创建项目数据库

### 4.1 重新登录MySQL（使用新密码）
```cmd
mysql -u root -p
```
输入密码：`root`

### 4.2 执行建表脚本
```sql
-- 方式1：在MySQL命令行内执行
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql;
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql;
```

或者

```cmd
-- 方式2：从CMD命令行执行（退出MySQL后）
mysql -u root -p < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
mysql -u root -p tcm_science_network < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"
```

---

## ✅ 第五步：验证安装

### 5.1 检查数据库
```sql
-- 登录MySQL
mysql -u root -p

-- 查看所有数据库
SHOW DATABASES;

-- 切换到项目数据库
USE tcm_science_network;

-- 查看所有表
SHOW TABLES;

-- 查看示例数据
SELECT * FROM herb LIMIT 3;
SELECT * FROM user;

-- 退出
exit;
```

---

## 🔧 MySQL 9.5.0 新特性和语法变化

### 1. 字符集默认变化
- MySQL 9.5.0 默认字符集已经是 `utf8mb4`
- 排序规则推荐使用 `utf8mb4_unicode_ci`

### 2. 认证插件
MySQL 9.5.0 默认使用 `caching_sha2_password` 认证插件

如果需要兼容旧版本客户端，可以改为 `mysql_native_password`：
```sql
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root';
```

### 3. SQL模式推荐配置
```sql
-- 查看当前SQL模式
SELECT @@sql_mode;

-- 设置SQL模式（已在my.ini中配置）
SET GLOBAL sql_mode = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION';
```

### 4. 创建用户语法（MySQL 9.5.0）
```sql
-- 创建新用户
CREATE USER 'tcmuser'@'localhost' IDENTIFIED BY 'password123';

-- 授权
GRANT ALL PRIVILEGES ON tcm_science_network.* TO 'tcmuser'@'localhost';

-- 刷新权限
FLUSH PRIVILEGES;
```

### 5. 查看版本信息
```sql
SELECT VERSION();
SHOW VARIABLES LIKE '%version%';
```

---

## 🛠️ 常用MySQL 9.5.0管理命令

### 服务管理
```cmd
# 启动服务
net start MySQL95

# 停止服务
net stop MySQL95

# 重启服务
net stop MySQL95 && net start MySQL95

# 卸载服务
sc delete MySQL95
```

### 数据库备份
```cmd
# 备份整个数据库
mysqldump -u root -p tcm_science_network > backup.sql

# 备份特定表
mysqldump -u root -p tcm_science_network herb prescription > backup_tables.sql

# 恢复数据库
mysql -u root -p tcm_science_network < backup.sql
```

### 查看数据库状态
```sql
-- 查看所有连接
SHOW PROCESSLIST;

-- 查看数据库大小
SELECT
    table_schema AS 'Database',
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS 'Size (MB)'
FROM information_schema.tables
GROUP BY table_schema;

-- 查看表信息
SHOW TABLE STATUS FROM tcm_science_network;
```

---

## 🔐 安全配置建议

### 1. 删除匿名用户
```sql
DELETE FROM mysql.user WHERE User='';
FLUSH PRIVILEGES;
```

### 2. 禁止root远程登录
```sql
DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');
FLUSH PRIVILEGES;
```

### 3. 删除test数据库
```sql
DROP DATABASE IF EXISTS test;
```

---

## ⚠️ 常见问题解决

### 问题1：服务启动后立即停止
**原因**: 配置文件路径错误或数据目录未初始化

**解决**:
1. 检查 `my.ini` 中的路径是否正确
2. 确保数据目录已初始化（`mysqld --initialize`）
3. 查看错误日志：`D:\25375\mysql-9.5.0-winx64\data\mysql_error.log`

### 问题2：忘记root密码
**解决**:
```cmd
# 1. 停止MySQL服务
net stop MySQL95

# 2. 跳过权限验证启动
mysqld --skip-grant-tables --console

# 3. 新开一个CMD窗口，登录MySQL（无需密码）
mysql -u root

# 4. 重置密码
USE mysql;
UPDATE user SET authentication_string='' WHERE User='root';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';
exit;

# 5. 关闭跳过权限的mysqld进程，正常启动服务
net start MySQL95
```

### 问题3：端口3306被占用
**解决**:
```cmd
# 查看占用3306端口的程序
netstat -ano | findstr :3306

# 修改my.ini中的端口号
port=3307
```

---

## 📝 项目专用快速命令

### 一键初始化项目数据库（管理员CMD）
```cmd
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysql -u root -p -e "SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql; SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql;"
```

### 验证数据导入成功
```cmd
mysql -u root -p -e "USE tcm_science_network; SELECT COUNT(*) AS herb_count FROM herb; SELECT COUNT(*) AS user_count FROM user; SELECT COUNT(*) AS prescription_count FROM prescription;"
```

预期输出：
- herb_count: 8
- user_count: 2
- prescription_count: 4

---

## 🎯 完成后的后端配置

确保后端 `application.yml` 配置正确：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/tcm_science_network?useUnicode=true&characterEncoding=utf8&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    username: root
    password: root  # 改为你设置的密码
    driver-class-name: com.mysql.cj.jdbc.Driver
```

**注意**: MySQL 9.5.0 完全兼容 MySQL 8.0 的JDBC驱动（项目中的 `mysql-connector-j:8.0.33`）

---

## ✅ 快速启动检查清单

- [ ] 以管理员身份打开CMD
- [ ] 复制my.ini配置文件到MySQL目录
- [ ] 执行 `mysqld --initialize --console` 并记录临时密码
- [ ] 安装MySQL服务：`mysqld --install MySQL95`
- [ ] 启动服务：`net start MySQL95`
- [ ] 使用临时密码登录并修改root密码
- [ ] 导入项目SQL脚本（init.sql + sample_data.sql）
- [ ] 验证数据导入成功
- [ ] 修改后端application.yml配置
- [ ] 启动后端服务测试连接

---

## 🎉 全部完成！

数据库启动后，按照 [QUICKSTART.md](QUICKSTART.md) 启动后端和前端服务即可。

**祝您使用愉快！传承中医智慧，弘扬传统文化！** 🌿
