# 中医文化科普网络系统

一个基于Spring Boot + Vue 3的中医文化科普平台，提供药材百科、方剂大全、科普文章等功能。

## 📖 项目简介

本系统旨在传播中医药文化，为用户提供全面的中医药知识科普服务。系统包含：

- 🌿 **药材百科**：详细的中药材信息，包括功效、用法、禁忌等
- 💊 **方剂大全**：经典中医方剂的组成、功效和应用
- 📚 **科普文章**：中医药相关的科普文章和知识分享
- ⭐ **收藏功能**：用户可收藏感兴趣的药材、方剂和文章
- 👤 **用户管理**：用户注册、登录、个人信息管理
- 🔐 **管理后台**：管理员可管理所有内容和用户

## 🛠️ 技术栈

### 后端
- **框架**: Spring Boot 2.7.14
- **数据库**: MySQL 8.0.39
- **ORM**: MyBatis-Plus 3.5.3.1
- **安全**: JWT (JSON Web Token)
- **工具**: Lombok, Hutool

### 前端
- **框架**: Vue 3
- **构建工具**: Vite
- **UI组件**: Element Plus
- **HTTP客户端**: Axios
- **路由**: Vue Router
- **状态管理**: Pinia

## 📦 项目结构

```
中医文化科普网络系统/
├── backend/                  # 后端项目
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── com/tcm/
│   │   │   │       ├── controller/    # 控制器
│   │   │   │       ├── service/       # 服务层
│   │   │   │       ├── mapper/        # 数据访问层
│   │   │   │       ├── entity/        # 实体类
│   │   │   │       ├── config/        # 配置类
│   │   │   │       └── util/          # 工具类
│   │   │   └── resources/
│   │   │       └── application.yml    # 配置文件
│   │   └── test/
│   └── pom.xml                        # Maven配置
│
├── frontend/                 # 前端项目
│   ├── src/
│   │   ├── api/             # API接口
│   │   ├── components/      # 组件
│   │   ├── views/           # 页面
│   │   ├── router/          # 路由
│   │   ├── store/           # 状态管理
│   │   ├── utils/           # 工具类
│   │   ├── App.vue          # 根组件
│   │   └── main.js          # 入口文件
│   ├── public/              # 静态资源
│   ├── package.json         # npm配置
│   └── vite.config.js       # Vite配置
│
├── sql/                     # 数据库脚本
│   ├── init_final.sql       # 数据库结构
│   └── sample_data_final.sql # 示例数据
│
├── 部署文档.md              # 完整部署文档
├── 快速部署指南.md          # 快速部署指南
├── 启动后端.bat             # Windows后端启动脚本
├── 启动前端.bat             # Windows前端启动脚本
├── 初始化数据库.bat         # Windows数据库初始化脚本
├── start-backend.sh         # Linux/macOS后端启动脚本
├── start-frontend.sh        # Linux/macOS前端启动脚本
└── init-database.sh         # Linux/macOS数据库初始化脚本
```

## 🚀 快速开始

### 环境要求

- MySQL 8.0.39
- Java JDK 17 或 21
- Maven 3.6+
- Node.js 16+

### 部署步骤

#### 方式一：使用脚本（推荐）

**Windows系统：**

1. 双击运行 `初始化数据库.bat`
2. 双击运行 `启动后端.bat`
3. 双击运行 `启动前端.bat`
4. 浏览器访问 http://localhost:5173

**macOS/Linux系统：**

```bash
# 添加执行权限
chmod +x init-database.sh start-backend.sh start-frontend.sh

# 初始化数据库
./init-database.sh

# 启动后端（新开终端1）
./start-backend.sh

# 启动前端（新开终端2）
./start-frontend.sh
```

然后浏览器访问 http://localhost:5173

#### 方式二：手动部署

详细步骤请参考：
- **完整部署文档**: [部署文档.md](./部署文档.md)
- **快速部署指南**: [快速部署指南.md](./快速部署指南.md)

### 测试账号

| 账号类型 | 用户名 | 密码 | 说明 |
|---------|--------|------|------|
| 管理员 | admin | admin123 | 完整的管理权限 |
| 普通用户 | testuser | 123456 | 浏览和收藏功能 |

## 📝 功能特性

### 用户端功能

1. **首页**
   - 系统概览
   - 热门药材推荐
   - 最新文章展示

2. **药材百科**
   - 药材列表浏览
   - 分类筛选
   - 详细信息查看
   - 收藏药材

3. **方剂大全**
   - 方剂列表浏览
   - 分类筛选
   - 组成和功效查看
   - 收藏方剂

4. **科普文章**
   - 文章列表浏览
   - 分类筛选
   - 文章阅读
   - 收藏文章

5. **个人中心**
   - 个人信息管理
   - 我的收藏
   - 密码修改

### 管理端功能

1. **药材管理**
   - 添加药材
   - 编辑药材信息
   - 删除药材
   - 批量管理

2. **方剂管理**
   - 添加方剂
   - 编辑方剂信息
   - 删除方剂
   - 批量管理

3. **文章管理**
   - 发布文章
   - 编辑文章
   - 删除文章
   - 文章审核

4. **用户管理**
   - 查看用户列表
   - 用户信息管理
   - 权限管理

## 🔧 配置说明

### 后端配置

配置文件位置：`backend/src/main/resources/application.yml`

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/tcm_science_network
    username: root
    password: 123456  # 修改为你的MySQL密码
```

### 前端配置

API配置文件：`frontend/src/utils/request.js`

```javascript
const request = axios.create({
  baseURL: 'http://localhost:8080/api',  # 后端API地址
  timeout: 10000
});
```

## 📚 API文档

后端启动后，主要接口如下：

### 认证接口
- `POST /api/user/login` - 用户登录
- `POST /api/user/register` - 用户注册
- `GET /api/user/info` - 获取用户信息

### 药材接口
- `GET /api/herb/list` - 获取药材列表
- `GET /api/herb/{id}` - 获取药材详情
- `POST /api/herb` - 添加药材（需要管理员权限）
- `PUT /api/herb/{id}` - 更新药材（需要管理员权限）
- `DELETE /api/herb/{id}` - 删除药材（需要管理员权限）

### 方剂接口
- `GET /api/prescription/list` - 获取方剂列表
- `GET /api/prescription/{id}` - 获取方剂详情
- `POST /api/prescription` - 添加方剂（需要管理员权限）
- `PUT /api/prescription/{id}` - 更新方剂（需要管理员权限）
- `DELETE /api/prescription/{id}` - 删除方剂（需要管理员权限）

### 文章接口
- `GET /api/article/list` - 获取文章列表
- `GET /api/article/{id}` - 获取文章详情
- `POST /api/article` - 发布文章（需要管理员权限）
- `PUT /api/article/{id}` - 更新文章（需要管理员权限）
- `DELETE /api/article/{id}` - 删除文章（需要管理员权限）

### 收藏接口
- `GET /api/collection/list` - 获取我的收藏
- `POST /api/collection` - 添加收藏
- `DELETE /api/collection/{id}` - 取消收藏

## 🐛 常见问题

### 1. 后端启动失败

**端口被占用**
```bash
# Windows
netstat -ano | findstr :8080
taskkill /F /PID xxxxx

# macOS/Linux
lsof -ti:8080 | xargs kill -9
```

**数据库连接失败**
- 检查MySQL服务是否启动
- 检查 `application.yml` 中的密码是否正确

### 2. 前端启动失败

**依赖安装失败**
```bash
# 清理缓存
npm cache clean --force

# 使用国内镜像
npm install --registry=https://registry.npmmirror.com
```

### 3. 登录失败

**JAXB相关错误**
- 确保 `pom.xml` 包含 `jaxb-api` 和 `jaxb-runtime` 依赖
- 重启后端服务

更多问题解决方案请查看 [部署文档.md](./部署文档.md) 的"常见问题"章节。

## 📄 许可证

本项目仅用于学习和毕业设计用途。

## 🤝 贡献

欢迎提出问题和改进建议。

## 📧 联系方式

如有问题，请查阅部署文档或检查：
1. 后端控制台日志
2. 前端浏览器控制台
3. MySQL错误日志

---

**祝使用愉快！** 🎉
