# 🚀 项目启动完整指南

## 项目信息
- **项目名称**: 中医文化科普网络系统
- **技术栈**: SpringBoot 2.7.14 + Vue 3 + MySQL 9.5.0

---

## ⚡ 快速启动（推荐）

**双击运行**: [START_PROJECT.bat](START_PROJECT.bat)

此脚本会自动启动后端和前端服务，并在浏览器打开应用。

> **注意**: MySQL需要手动以管理员权限启动（见下方详细步骤）

---

## 📝 手动启动步骤

### 第一步：启动MySQL数据库 ⚠️ 需要管理员权限

**方式1：命令行启动（推荐）**

1. **以管理员身份**打开命令提示符（PowerShell）
   - 按 `Win + X`
   - 选择"Windows PowerShell（管理员）"或"命令提示符（管理员）"

2. 执行启动命令：
   ```cmd
   cd /d D:\25375\mysql-9.5.0-winx64\bin
   mysqld --console
   ```

3. 等待看到以下提示（表示启动成功）：
   ```
   [Server] X Plugin ready for connections. Socket: 'D:\25375\mysql-9.5.0-winx64\data\mysqlx.sock'
   [Server] /usr/sbin/mysqld: ready for connections. Version: '9.5.0'
   ```

4. **保持此窗口打开**，不要关闭！

**方式2：注册为Windows服务**

如果想让MySQL作为Windows服务自动启动，以管理员身份执行：
```cmd
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysqld --install MySQL95
net start MySQL95
```

---

### 第二步：导入数据库（⚠️ 仅首次运行）

如果是第一次运行项目，需要导入数据库：

1. 打开**新的**命令提示符窗口（普通权限即可）

2. 登录MySQL：
   ```cmd
   cd /d D:\25375\mysql-9.5.0-winx64\bin
   mysql -u root -p
   ```

3. 输入root密码（根据您的MySQL配置）

4. 导入数据库：
   ```sql
   SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql;
   SOURCE D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql;
   exit;
   ```

   或者使用命令行直接导入：
   ```cmd
   mysql -u root -p < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\init.sql"
   mysql -u root -p tcm_science_network < "D:\Projects\The Science Network of Traditional Chinese Medicine\sql\sample_data.sql"
   ```

5. 验证数据导入成功：
   ```cmd
   mysql -u root -p -e "USE tcm_science_network; SELECT COUNT(*) FROM herb; SELECT COUNT(*) FROM user;"
   ```

   应该看到：
   - herb表：8条记录
   - user表：2条记录

---

### 第三步：启动后端服务

1. 打开新的命令提示符窗口

2. 进入后端目录并启动：
   ```cmd
   cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\backend"
   mvn spring-boot:run
   ```

3. 等待看到以下提示（表示启动成功）：
   ```
   ========================================
   中医文化科普网络系统启动成功！
   访问地址: http://localhost:8080/api
   ========================================
   ```

4. 测试后端API：
   - 在浏览器访问：http://localhost:8080/api/herb/list?page=1&size=10
   - 应该返回药材列表的JSON数据

---

### 第四步：启动前端服务

1. 打开新的命令提示符窗口

2. 进入前端目录：
   ```cmd
   cd /d "D:\Projects\The Science Network of Traditional Chinese Medicine\frontend"
   ```

3. 安装依赖（⚠️ 仅首次运行）：
   ```cmd
   npm install
   ```

   如果安装慢，可以使用淘宝镜像：
   ```cmd
   npm install --registry=https://registry.npmmirror.com
   ```

4. 启动开发服务器：
   ```cmd
   npm run dev
   ```

5. 看到以下提示表示成功：
   ```
   VITE v7.x.x  ready in xxx ms
   ➜  Local:   http://localhost:5173/
   ```

---

## 🎉 访问系统

### 前端地址
```
http://localhost:5173
```

### 后端API地址
```
http://localhost:8080/api
```

### 测试账号

**管理员账号**
- 用户名: `admin`
- 密码: `admin123`
- 权限: 可访问后台管理

**普通用户账号**
- 用户名: `testuser`
- 密码: `123456`
- 权限: 基本功能

---

## 📋 启动检查清单

启动项目前，请确保：

- [ ] JDK 1.8+ 已安装（`java -version`）
- [ ] Maven 3.6+ 已安装（`mvn -version`）
- [ ] Node.js 16+ 已安装（`node -version`）
- [ ] MySQL 9.5.0 在 D:\25375\mysql-9.5.0-winx64
- [ ] MySQL数据目录已初始化
- [ ] 以管理员身份运行MySQL

---

## 🔧 常见问题

### 1. MySQL启动失败

**问题**: 提示权限错误（Permission denied）

**解决**:
- 必须以**管理员身份**运行命令提示符
- 按 `Win + X`，选择"Windows PowerShell（管理员）"

---

### 2. 端口被占用

**问题**: 提示端口8080或3306已被占用

**解决**:
```cmd
# 查看占用端口的进程
netstat -ano | findstr :8080
netstat -ano | findstr :3306

# 结束进程（PID是上面命令返回的进程ID）
taskkill /F /PID <PID>
```

---

### 3. 后端无法连接数据库

**问题**: 后端启动时报错 "Cannot connect to database"

**解决**:
1. 确认MySQL已启动
2. 检查 `backend/src/main/resources/application.yml` 中的数据库密码
3. 确认数据库已创建（`tcm_science_network`）

---

### 4. 前端无法访问后端

**问题**: 前端页面显示网络错误

**解决**:
1. 确认后端服务已启动（端口8080）
2. 检查浏览器控制台的Network选项卡
3. 确认前端 `vite.config.js` 的proxy配置正确

---

### 5. npm install 失败

**问题**: 依赖安装失败或很慢

**解决**:
```cmd
# 清除npm缓存
npm cache clean --force

# 使用淘宝镜像
npm install --registry=https://registry.npmmirror.com

# 或使用cnpm
npm install -g cnpm --registry=https://registry.npmmirror.com
cnpm install
```

---

## 🎯 功能测试建议

启动成功后，建议按以下顺序测试：

1. **首页浏览** - 查看系统介绍
2. **用户注册** - 注册新账号
3. **用户登录** - 使用测试账号登录
4. **药材查询** - 浏览和搜索药材信息
5. **方剂查询** - 查看方剂详情
6. **体质测试** - 完成体质测试并查看结果
7. **文化长廊** - 浏览中医文化文章
8. **后台管理** - 使用admin账号登录后台

---

## 📊 服务状态监控

### 查看MySQL状态
```cmd
cd /d D:\25375\mysql-9.5.0-winx64\bin
mysql -u root -p -e "SHOW PROCESSLIST;"
```

### 查看后端日志
后端日志会在命令行窗口实时显示

### 查看前端日志
前端日志会在命令行窗口实时显示，也可以在浏览器开发者工具的Console查看

---

## 🛑 停止服务

### 停止顺序（推荐）
1. 前端服务 - 在前端窗口按 `Ctrl + C`
2. 后端服务 - 在后端窗口按 `Ctrl + C`
3. MySQL服务 - 在MySQL窗口按 `Ctrl + C`

或者直接关闭对应的命令行窗口

---

## 📚 相关文档

- [README.md](README.md) - 项目总览
- [QUICKSTART.md](QUICKSTART.md) - 快速启动指南
- [MYSQL95_SETUP.md](MYSQL95_SETUP.md) - MySQL 9.5.0详细配置
- [MYSQL95_COMMANDS.md](MYSQL95_COMMANDS.md) - MySQL命令速查
- [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - 项目完成总结

---

## 💡 开发提示

### 后端开发
- 修改代码后会自动重启（DevTools）
- API文档：http://localhost:8080/api/swagger-ui.html

### 前端开发
- 修改代码后会自动热更新
- 使用Vue DevTools浏览器插件调试

---

**祝您使用愉快！传承中医智慧，弘扬传统文化！** 🌿
