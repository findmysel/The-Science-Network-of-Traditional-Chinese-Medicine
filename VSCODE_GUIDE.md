# 🚀 在VS Code中运行项目指南

## ✅ 前置要求

1. ✅ MySQL 8.0服务已启动
2. ✅ 数据库已导入（执行init_fixed.sql和sample_data.sql）
3. ✅ JDK 1.8+已安装
4. ✅ Maven已安装
5. ✅ Node.js已安装

---

## 📂 第一步：在VS Code中打开项目

1. 打开VS Code
2. 点击 **文件 > 打开文件夹** (或按 <kbd>Ctrl</kbd> + <kbd>K</kbd>, <kbd>Ctrl</kbd> + <kbd>O</kbd>)
3. 选择项目文件夹：`D:\Projects\The Science Network of Traditional Chinese Medicine`
4. 点击"选择文件夹"

---

## 🔌 第二步：安装推荐扩展（首次打开）

VS Code会提示安装推荐扩展：

### 必需扩展：
- ✅ **Extension Pack for Java** - Java开发支持
- ✅ **Spring Boot Extension Pack** - SpringBoot支持
- ✅ **Volar** - Vue 3支持

### 可选扩展：
- ESLint - 代码检查
- Prettier - 代码格式化
- MySQL - 数据库管理

点击右下角弹出的提示 **"安装推荐的扩展"** 即可一键安装。

---

## 🎯 第三步：运行项目

### 方式1：使用VS Code任务（推荐⭐⭐⭐⭐⭐）

我已经为您配置好了VS Code任务，使用超级简单：

1. 按 <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd> 打开命令面板
2. 输入 `Tasks: Run Task`
3. 选择 **"启动全部服务"**

这会自动启动后端和前端！

#### 其他可用任务：
- **启动后端 (Backend)** - 只启动SpringBoot
- **启动前端 (Frontend)** - 只启动Vue
- **安装前端依赖** - 运行npm install
- **停止所有Java进程** - 停止后端
- **停止所有Node进程** - 停止前端

---

### 方式2：使用集成终端（传统方式）

#### 启动后端：

1. 按 <kbd>Ctrl</kbd> + <kbd>`</kbd> 打开集成终端
2. 执行命令：
   ```bash
   cd backend
   mvn spring-boot:run
   ```

#### 启动前端：

1. 点击终端右上角的 **"+"** 新建终端
2. 执行命令：
   ```bash
   cd frontend
   npm install
   npm run dev
   ```

---

### 方式3：使用Spring Boot Dashboard（最直观）

如果安装了Spring Boot扩展：

1. 点击左侧边栏的 **Spring Boot Dashboard** 图标（靴子图标）
2. 会自动检测到 `TcmScienceNetworkApplication`
3. 点击右侧的 **播放按钮 ▶️** 启动后端

---

## 🖥️ VS Code界面布局建议

### 推荐布局：

```
┌─────────────────────────────────────────────┐
│  VS Code                            [- □ ×] │
├──┬──────────────────────────────────────────┤
│文│  编辑器区域（代码文件）                    │
│件│                                           │
│树│                                           │
│  │                                           │
├──┼──────────────────────────────────────────┤
│  │  终端1: 后端 (mvn spring-boot:run)        │
│  ├──────────────────────────────────────────┤
│  │  终端2: 前端 (npm run dev)                │
└──┴──────────────────────────────────────────┘
```

### 如何分屏显示多个终端：

1. 打开第一个终端：<kbd>Ctrl</kbd> + <kbd>`</kbd>
2. 点击终端右上角的 **"分屏"** 图标（或按 <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>5</kbd>）
3. 现在可以同时看到两个终端

---

## ✅ 验证启动成功

### 后端启动成功标志：

在终端中看到：
```
========================================
中医文化科普网络系统启动成功！
访问地址: http://localhost:8080/api
========================================
```

### 前端启动成功标志：

在终端中看到：
```
VITE v7.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

### 访问系统：

在VS Code中按住 <kbd>Ctrl</kbd> 点击终端中的 `http://localhost:5173` 链接，会自动在浏览器中打开。

或者手动访问：**http://localhost:5173**

---

## 🎮 VS Code快捷键速查

### 常用快捷键：

| 功能 | 快捷键 |
|------|--------|
| 打开命令面板 | <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd> |
| 打开/关闭终端 | <kbd>Ctrl</kbd> + <kbd>`</kbd> |
| 新建终端 | <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>`</kbd> |
| 分屏终端 | <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>5</kbd> |
| 切换终端 | <kbd>Alt</kbd> + <kbd>↑</kbd>/<kbd>↓</kbd> |
| 查找文件 | <kbd>Ctrl</kbd> + <kbd>P</kbd> |
| 全局搜索 | <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>F</kbd> |
| 保存所有文件 | <kbd>Ctrl</kbd> + <kbd>K</kbd>, <kbd>S</kbd> |
| 格式化代码 | <kbd>Shift</kbd> + <kbd>Alt</kbd> + <kbd>F</kbd> |

---

## 🔧 调试功能（高级）

### 调试后端Java代码：

1. 在代码行号左侧点击添加断点（红点）
2. 按 <kbd>F5</kbd> 启动调试
3. 选择 "Java" 调试环境
4. 访问API触发断点

### 调试前端Vue代码：

1. 在Chrome中安装Vue DevTools扩展
2. 在Vue文件中添加 `debugger;` 语句
3. 打开浏览器开发者工具（<kbd>F12</kbd>）

---

## 📊 查看日志

### 后端日志：
在运行后端的终端中实时显示

### 前端日志：
- 终端日志：在运行前端的终端中
- 浏览器日志：按 <kbd>F12</kbd> 打开开发者工具 > Console

---

## 🛑 停止服务

### 方式1：使用任务
1. <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd>
2. 输入 `Tasks: Run Task`
3. 选择 **"停止所有Java进程"** 或 **"停止所有Node进程"**

### 方式2：在终端中
在对应的终端中按 <kbd>Ctrl</kbd> + <kbd>C</kbd>

### 方式3：关闭终端
直接点击终端右上角的 **"垃圾桶"** 图标

---

## 📁 项目结构导航

VS Code中的文件树：

```
TCM Science Network
├── .vscode/              # VS Code配置（已自动生成）
│   ├── tasks.json        # 任务配置
│   ├── settings.json     # 项目设置
│   └── extensions.json   # 推荐扩展
├── backend/              # 后端项目
│   ├── src/
│   │   └── main/
│   │       ├── java/     # Java源码
│   │       └── resources/ # 配置文件
│   └── pom.xml           # Maven配置
├── frontend/             # 前端项目
│   ├── src/
│   │   ├── views/        # 页面
│   │   ├── components/   # 组件
│   │   ├── router/       # 路由
│   │   └── api/          # API封装
│   └── package.json      # npm配置
├── sql/                  # 数据库脚本
└── docs/                 # 文档
```

---

## 💡 开发提示

### 1. 自动保存
- 点击 **文件 > 自动保存** 开启自动保存
- 或在设置中搜索 `files.autoSave` 设置为 `afterDelay`

### 2. 代码格式化
- 右键代码 > **格式化文档**
- 或按 <kbd>Shift</kbd> + <kbd>Alt</kbd> + <kbd>F</kbd>

### 3. 智能提示
- Java：输入代码时会自动提示
- Vue：在 `<template>` 和 `<script>` 中都有智能提示

### 4. 快速查找
- 按住 <kbd>Ctrl</kbd> 点击函数/变量名可跳转到定义
- 按 <kbd>Alt</kbd> + <kbd>←</kbd> 返回上一位置

---

## 🎯 测试账号

启动后使用以下账号登录：

- **管理员**: admin / admin123
- **普通用户**: testuser / 123456

---

## ❓ 常见问题

### Q: 扩展安装失败？
**A**: 检查网络连接，或使用VPN

### Q: 后端启动失败？
**A**:
1. 检查MySQL是否启动
2. 检查端口8080是否被占用
3. 查看终端错误信息

### Q: 前端启动失败？
**A**:
1. 删除 `frontend/node_modules` 文件夹
2. 重新运行 `npm install`
3. 检查Node.js版本（需要16+）

### Q: 修改代码后不生效？
**A**:
- 前端：会自动热更新，刷新浏览器
- 后端：需要重启服务（DevTools会自动重启）

---

## 🎉 开始开发！

现在您已经掌握了在VS Code中运行项目的所有技能！

**立即体验：**
1. 按 <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd>
2. 运行 **"启动全部服务"**
3. 在浏览器访问 http://localhost:5173

**祝您开发愉快！传承中医智慧，弘扬传统文化！** 🌿
