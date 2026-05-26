# 🚀 MySQL 8.0 项目快速启动指南

## ✅ MySQL 8.0.39 已就绪！

您的MySQL 8.0服务已经在运行，现在只需3步即可启动项目：

---

## 📋 第一步：导入数据库（⚠️ 仅首次运行）

### 方式1：使用MySQL命令行客户端（推荐）

打开命令提示符（无需管理员权限），执行：

```cmd
mysql -u root -p
```

输入您的MySQL root密码后，在MySQL命令行中执行：

```sql
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql;
SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql;
exit;
```

### 方式2：直接从命令行导入

```cmd
mysql -u root -p < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
mysql -u root -p tcm_science_network < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"
```

### 验证数据导入成功

```cmd
mysql -u root -p -e "USE tcm_science_network; SELECT COUNT(*) FROM herb; SELECT COUNT(*) FROM user;"
```

应该看到：
- herb表：8条记录
- user表：2条记录

---

## 📋 第二步：启动后端服务

打开新的命令提示符窗口：

```cmd
cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\backend"
mvn spring-boot:run
```

**等待看到**：
```
========================================
中医文化科普网络系统启动成功！
访问地址: http://localhost:8080/api
========================================
```

**测试后端**：在浏览器访问
- http://localhost:8080/api/herb/list?page=1&size=10

---

## 📋 第三步：启动前端服务

打开新的命令提示符窗口：

```cmd
cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\frontend"

# 首次运行需要安装依赖
npm install

# 启动开发服务器
npm run dev
```

**等待看到**：
```
VITE ready in xxx ms
➜  Local:   http://localhost:5173/
```

---

## 🎉 访问系统

在浏览器打开：**http://localhost:5173**

### 测试账号
- **管理员**: admin / admin123
- **普通用户**: testuser / 123456

---

## ⚡ 一键启动脚本（可选）

也可以双击运行：**[START_PROJECT.bat](START_PROJECT.bat)**

此脚本会自动启动后端和前端服务。

---

## 📝 常见问题

### 问题1：MySQL密码不对
- 输入您安装MySQL 8.0时设置的root密码
- 如果忘记密码，需要重置MySQL密码

### 问题2：数据库已存在
如果之前导入过数据库，可以跳过第一步，直接启动后端和前端。

### 问题3：端口被占用
```cmd
# 检查端口占用
netstat -ano | findstr :3306
netstat -ano | findstr :8080
netstat -ano | findstr :5173
```

---

## ✅ 启动成功标志

当您看到：
1. ✅ MySQL服务运行中（已确认）
2. ✅ 数据库导入成功（8个药材，2个用户）
3. ✅ 后端启动成功（http://localhost:8080/api）
4. ✅ 前端启动成功（http://localhost:5173）

**项目就完全运行起来了！** 🎉

---

**下一步：请按照上述步骤执行，有任何问题随时告诉我！** 🚀
