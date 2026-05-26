# MySQL 9.5.0 快速命令参考

## 🎯 项目专用命令速查表

### 一、服务管理（需要管理员权限）

```cmd
# 初始化MySQL数据目录（首次安装）
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysqld --initialize --console

# 安装MySQL服务
mysqld --install MySQL95 --defaults-file="D:\25375\mysql-9.5.0-winx64\my.ini"

# 启动服务
net start MySQL95

# 停止服务
net stop MySQL95

# 重启服务
net stop MySQL95 && net start MySQL95

# 卸载服务
sc delete MySQL95

# 检查服务状态
sc query MySQL95
```

---

## 二、用户认证（MySQL 9.5.0 语法）

### 首次登录（使用临时密码）
```cmd
mysql -u root -p
```

### 修改root密码（MySQL 9.5.0 推荐语法）
```sql
-- 方法1：ALTER USER（推荐）
ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';

-- 方法2：SET PASSWORD
SET PASSWORD FOR 'root'@'localhost' = 'root';

-- 刷新权限
FLUSH PRIVILEGES;
```

### 创建新用户（MySQL 9.5.0 语法）
```sql
-- 创建用户并设置密码
CREATE USER 'tcmuser'@'localhost' IDENTIFIED BY 'password123';

-- 授予所有权限
GRANT ALL PRIVILEGES ON tcm_science_network.* TO 'tcmuser'@'localhost';

-- 授予特定权限
GRANT SELECT, INSERT, UPDATE, DELETE ON tcm_science_network.* TO 'tcmuser'@'localhost';

-- 刷新权限
FLUSH PRIVILEGES;

-- 查看用户权限
SHOW GRANTS FOR 'tcmuser'@'localhost';

-- 删除用户
DROP USER 'tcmuser'@'localhost';
```

### 修改认证插件（兼容性）
```sql
-- 查看当前认证插件
SELECT user, host, plugin FROM mysql.user WHERE user='root';

-- 改为 mysql_native_password（兼容旧客户端）
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root';

-- 改为 caching_sha2_password（MySQL 9.5默认，更安全）
ALTER USER 'root'@'localhost' IDENTIFIED WITH caching_sha2_password BY 'root';
```

---

## 三、数据库操作

### 导入项目SQL脚本
```cmd
# 方式1：命令行直接导入
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysql -u root -p < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
mysql -u root -p tcm_science_network < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"

# 方式2：登录后使用SOURCE命令
mysql -u root -p
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql;
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql;
```

### 基本数据库命令
```sql
-- 查看所有数据库
SHOW DATABASES;

-- 创建数据库（MySQL 9.5.0 默认utf8mb4）
CREATE DATABASE tcm_science_network CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 删除数据库
DROP DATABASE IF EXISTS tcm_science_network;

-- 切换数据库
USE tcm_science_network;

-- 查看当前数据库
SELECT DATABASE();

-- 查看所有表
SHOW TABLES;

-- 查看表结构
DESC herb;
SHOW CREATE TABLE herb;

-- 查看表索引
SHOW INDEX FROM herb;
```

---

## 四、数据查询（项目专用）

### 验证示例数据
```sql
-- 登录MySQL
mysql -u root -p

-- 切换到项目数据库
USE tcm_science_network;

-- 查看药材数量（应该是8个）
SELECT COUNT(*) AS total FROM herb;

-- 查看所有药材
SELECT id, name, pinyin, category FROM herb;

-- 查看方剂数量（应该是4个）
SELECT COUNT(*) AS total FROM prescription;

-- 查看所有方剂
SELECT id, name, category FROM prescription;

-- 查看文章数量（应该是4篇）
SELECT COUNT(*) AS total FROM article;

-- 查看所有用户（应该是2个）
SELECT id, username, nickname, role FROM user;

-- 查看方剂-药材关联
SELECT
    p.name AS prescription_name,
    h.name AS herb_name,
    ph.dosage
FROM prescription_herb ph
LEFT JOIN prescription p ON ph.prescription_id = p.id
LEFT JOIN herb h ON ph.herb_id = h.id;
```

### 常用查询示例
```sql
-- 按类别查询药材
SELECT * FROM herb WHERE category = '补益类';

-- 搜索药材（支持拼音）
SELECT * FROM herb WHERE name LIKE '%参%' OR pinyin LIKE '%shen%';

-- 分页查询
SELECT * FROM herb ORDER BY id DESC LIMIT 0, 10;

-- 查询用户的测试历史
SELECT * FROM test_result WHERE user_id = 1 ORDER BY create_time DESC;

-- 查询文章并按浏览量排序
SELECT id, title, type, views FROM article ORDER BY views DESC;
```

---

## 五、数据备份与恢复

### 备份数据库
```cmd
# 备份整个数据库
mysqldump -u root -p tcm_science_network > D:\backup\tcm_backup_%date:~0,4%%date:~5,2%%date:~8,2%.sql

# 备份特定表
mysqldump -u root -p tcm_science_network herb prescription > D:\backup\tcm_tables_backup.sql

# 备份数据库结构（不含数据）
mysqldump -u root -p --no-data tcm_science_network > D:\backup\tcm_schema.sql

# 只备份数据（不含结构）
mysqldump -u root -p --no-create-info tcm_science_network > D:\backup\tcm_data.sql
```

### 恢复数据库
```cmd
# 恢复整个数据库
mysql -u root -p tcm_science_network < D:\backup\tcm_backup.sql

# 恢复前先创建数据库
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS tcm_science_network CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p tcm_science_network < D:\backup\tcm_backup.sql
```

---

## 六、性能优化和监控

### 查看数据库状态
```sql
-- 查看MySQL版本
SELECT VERSION();

-- 查看所有变量
SHOW VARIABLES;

-- 查看字符集设置
SHOW VARIABLES LIKE 'character%';
SHOW VARIABLES LIKE 'collation%';

-- 查看连接信息
SHOW PROCESSLIST;

-- 查看数据库大小
SELECT
    table_schema AS 'Database',
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS 'Size (MB)'
FROM information_schema.tables
GROUP BY table_schema;

-- 查看表大小
SELECT
    table_name AS 'Table',
    ROUND((data_length + index_length) / 1024 / 1024, 2) AS 'Size (MB)'
FROM information_schema.tables
WHERE table_schema = 'tcm_science_network'
ORDER BY (data_length + index_length) DESC;

-- 查看表状态
SHOW TABLE STATUS FROM tcm_science_network;
```

### 性能分析
```sql
-- 分析查询性能
EXPLAIN SELECT * FROM herb WHERE category = '补益类';

-- 查看慢查询
SHOW VARIABLES LIKE 'slow_query%';

-- 开启查询分析
SET profiling = 1;
SELECT * FROM herb;
SHOW PROFILES;
SHOW PROFILE FOR QUERY 1;
```

---

## 七、索引管理

### 创建索引
```sql
-- 创建普通索引
CREATE INDEX idx_herb_category ON herb(category);

-- 创建唯一索引
CREATE UNIQUE INDEX idx_user_username ON user(username);

-- 创建复合索引
CREATE INDEX idx_article_type_views ON article(type, views);

-- 创建全文索引（MySQL 9.5.0 支持中文全文索引）
CREATE FULLTEXT INDEX idx_herb_name ON herb(name);
```

### 查看和删除索引
```sql
-- 查看表的索引
SHOW INDEX FROM herb;

-- 删除索引
DROP INDEX idx_herb_category ON herb;
```

---

## 八、事务处理（MySQL 9.5.0）

### 事务基本操作
```sql
-- 开始事务
START TRANSACTION;
-- 或
BEGIN;

-- 执行操作
INSERT INTO herb (name, category) VALUES ('测试药材', '补益类');
UPDATE user SET nickname = '新昵称' WHERE id = 1;

-- 提交事务
COMMIT;

-- 或回滚事务
ROLLBACK;

-- 设置保存点
SAVEPOINT sp1;
-- 回滚到保存点
ROLLBACK TO sp1;
```

### 查看事务隔离级别
```sql
-- 查看当前隔离级别
SELECT @@transaction_isolation;

-- 设置隔离级别
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

---

## 九、MySQL 9.5.0 特有功能

### 1. JSON数据类型操作
```sql
-- 创建包含JSON字段的表
CREATE TABLE herb_extended (
    id INT PRIMARY KEY AUTO_INCREMENT,
    herb_id INT,
    properties JSON
);

-- 插入JSON数据
INSERT INTO herb_extended (herb_id, properties) VALUES
(1, '{"color": "红色", "taste": "甘", "meridian": ["脾", "肺"]}');

-- 查询JSON数据
SELECT
    id,
    properties->>'$.color' AS color,
    properties->>'$.taste' AS taste
FROM herb_extended;

-- 更新JSON字段
UPDATE herb_extended
SET properties = JSON_SET(properties, '$.color', '黄色')
WHERE id = 1;
```

### 2. 窗口函数（Window Functions）
```sql
-- 为药材按类别排名
SELECT
    name,
    category,
    ROW_NUMBER() OVER (PARTITION BY category ORDER BY id) AS rank_in_category
FROM herb;

-- 累计浏览量
SELECT
    title,
    views,
    SUM(views) OVER (ORDER BY id) AS cumulative_views
FROM article;
```

### 3. 公用表表达式（CTE）
```sql
-- 使用CTE查询
WITH herb_summary AS (
    SELECT category, COUNT(*) AS herb_count
    FROM herb
    GROUP BY category
)
SELECT * FROM herb_summary WHERE herb_count > 2;
```

---

## 十、安全加固命令

### 清理和加固
```sql
-- 删除匿名用户
DELETE FROM mysql.user WHERE User='';

-- 删除远程root登录
DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');

-- 删除test数据库
DROP DATABASE IF EXISTS test;

-- 刷新权限
FLUSH PRIVILEGES;

-- 查看所有用户
SELECT user, host, plugin, authentication_string FROM mysql.user;
```

### 密码策略（MySQL 9.5.0）
```sql
-- 查看密码策略
SHOW VARIABLES LIKE 'validate_password%';

-- 设置密码策略（如果启用了密码验证插件）
SET GLOBAL validate_password.length = 8;
SET GLOBAL validate_password.policy = MEDIUM;
```

---

## 🎯 项目启动完整流程

### 一键初始化数据库（复制粘贴执行）
```cmd
# 1. 以管理员身份打开CMD，初始化MySQL
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysqld --initialize --console

# 2. 安装并启动服务
mysqld --install MySQL95
net start MySQL95

# 3. 登录并修改密码（使用显示的临时密码）
mysql -u root -p

# 在MySQL命令行中执行：
ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';
FLUSH PRIVILEGES;
exit;

# 4. 导入项目数据
mysql -u root -p < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
mysql -u root -p tcm_science_network < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"

# 5. 验证数据
mysql -u root -p -e "USE tcm_science_network; SELECT COUNT(*) FROM herb; SELECT COUNT(*) FROM user;"
```

---

## 📞 故障排查命令

```cmd
# 查看MySQL错误日志
type D:\25375\mysql-9.5.0-winx64\data\mysql_error.log

# 查看3306端口占用
netstat -ano | findstr :3306

# 检查MySQL进程
tasklist | findstr mysql

# 强制结束MySQL进程
taskkill /F /IM mysqld.exe

# 查看服务状态
sc query MySQL95
```

---

## ✅ 完成检查

执行以下命令验证一切正常：

```sql
mysql -u root -p

USE tcm_science_network;
SHOW TABLES;
SELECT COUNT(*) FROM herb;      -- 应该返回 8
SELECT COUNT(*) FROM user;      -- 应该返回 2
SELECT COUNT(*) FROM prescription; -- 应该返回 4
SELECT COUNT(*) FROM article;   -- 应该返回 4
exit;
```

如果所有数量都正确，说明数据库已经完美配置！🎉

---

**祝您使用顺利！传承中医智慧，弘扬传统文化！** 🌿
