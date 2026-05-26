# 中医文化科普网络系统 - 快速启动指南

## 项目完成情况

✅ **后端开发** - 100%完成
✅ **前端开发** - 100%完成
✅ **数据库设计** - 100%完成
✅ **示例数据** - 100%完成

## 一、环境准备

### 必需软件
1. **JDK 1.8+** - Java开发环境
2. **Maven 3.6+** - Java项目构建工具
3. **MySQL 8.0+ / 9.5.0** - 数据库（推荐MySQL 9.5.0）
4. **Node.js 16+** - 前端运行环境
5. **npm 或 yarn** - 前端包管理工具

> **注意**: 如果您使用MySQL 9.5.0，请参考 [MYSQL95_SETUP.md](MYSQL95_SETUP.md) 和 [MYSQL95_COMMANDS.md](MYSQL95_COMMANDS.md) 获取专门的安装和命令指南。

### 检查环境
```bash
# 检查Java版本
java -version

# 检查Maven版本
mvn -version

# 检查MySQL
mysql --version

# 检查Node.js
node --version

# 检查npm
npm --version
```

## 二、数据库配置

### 1. 创建数据库并导入数据

#### 方式一：使用命令行
```bash
# 登录MySQL
mysql -u root -p

# 执行SQL脚本
source D:/Projects/The Science Network of Traditional Chinese Medicine/sql/init.sql
source D:/Projects/The Science Network of Traditional Chinese Medicine/sql/sample_data.sql
```

#### 方式二：使用MySQL Workbench
1. 打开MySQL Workbench
2. 连接到MySQL服务器
3. 依次执行：
   - `sql/init.sql` - 创建数据库和表
   - `sql/sample_data.sql` - 导入示例数据

### 2. 修改后端数据库配置

编辑文件：`backend/src/main/resources/application.yml`

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/tcm_science_network
    username: root
    password: 你的MySQL密码  # 修改这里
```

## 三、启动后端服务

### 方式一：使用Maven命令
```bash
# 进入后端目录
cd backend

# 清理并安装依赖
mvn clean install

# 启动服务
mvn spring-boot:run
```

### 方式二：使用IDE（推荐）
1. 使用IDEA或Eclipse打开backend目录
2. 等待Maven下载依赖
3. 运行 `TcmScienceNetworkApplication.java` 的main方法

### 验证后端启动成功
看到以下输出表示成功：
```
========================================
中医文化科普网络系统启动成功！
访问地址: http://localhost:8080/api
========================================
```

测试接口：
- 浏览器访问：`http://localhost:8080/api/herb/list?page=1&size=10`
- 如果返回JSON数据，说明后端启动成功

## 四、启动前端服务

```bash
# 进入前端目录
cd frontend

# 安装依赖（首次运行）
npm install

# 启动开发服务器
npm run dev
```

### 验证前端启动成功
看到以下输出：
```
VITE v5.x.x  ready in xxx ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

浏览器访问：`http://localhost:5173`

## 五、测试账号

### 管理员账号
- **用户名**: admin
- **密码**: admin123
- **权限**: 可访问后台管理

### 普通用户账号
- **用户名**: testuser
- **密码**: 123456
- **权限**: 普通用户权限

## 六、功能测试清单

### 1. 用户功能
- [ ] 用户注册
- [ ] 用户登录
- [ ] 退出登录

### 2. 中医知识库
- [ ] 浏览药材列表
- [ ] 搜索药材
- [ ] 查看药材详情
- [ ] 浏览方剂列表
- [ ] 搜索方剂
- [ ] 查看方剂详情

### 3. 体质测试
- [ ] 进行体质测试（需要登录）
- [ ] 查看测试结果
- [ ] 获取养生建议

### 4. 文化长廊
- [ ] 浏览文章列表
- [ ] 按类型筛选文章
- [ ] 查看文章详情

### 5. 后台管理（需要管理员账号）
- [ ] 药材管理（查看、删除）
- [ ] 方剂管理（查看、删除）
- [ ] 文章管理（查看、删除）

## 七、常见问题

### 1. 后端无法启动

**问题**：数据库连接失败
**解决**：
- 检查MySQL服务是否启动
- 检查application.yml中的数据库配置
- 确认数据库名称、用户名、密码是否正确

**问题**：端口8080已被占用
**解决**：
- 修改`application.yml`中的`server.port`为其他端口
- 或关闭占用8080端口的程序

### 2. 前端无法启动

**问题**：npm install失败
**解决**：
```bash
# 清除npm缓存
npm cache clean --force

# 使用淘宝镜像
npm install --registry=https://registry.npmmirror.com

# 或使用cnpm
npm install -g cnpm --registry=https://registry.npmmirror.com
cnpm install
```

**问题**：无法访问后端API
**解决**：
- 确认后端服务已启动
- 检查前端vite.config.js中的proxy配置
- 确认后端运行在8080端口

### 3. 数据库问题

**问题**：导入SQL脚本失败
**解决**：
- 确认MySQL版本为8.0+
- 检查字符集是否为utf8mb4
- 分段执行SQL，查看具体错误信息

## 八、项目结构说明

```
项目根目录/
├── backend/              # 后端SpringBoot项目
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/com/tcm/
│   │   │   │   ├── entity/      # 实体类
│   │   │   │   ├── mapper/      # 数据访问层
│   │   │   │   ├── service/     # 业务逻辑层
│   │   │   │   ├── controller/  # 控制层
│   │   │   │   ├── config/      # 配置类
│   │   │   │   ├── common/      # 通用类
│   │   │   │   └── utils/       # 工具类
│   │   │   └── resources/
│   │   │       └── application.yml  # 配置文件
│   │   └── test/
│   └── pom.xml           # Maven配置
├── frontend/             # 前端Vue3项目
│   ├── src/
│   │   ├── api/         # API接口
│   │   ├── components/  # 组件
│   │   ├── router/      # 路由
│   │   ├── stores/      # 状态管理
│   │   ├── utils/       # 工具函数
│   │   ├── views/       # 页面
│   │   ├── App.vue      # 根组件
│   │   └── main.js      # 入口文件
│   ├── package.json     # npm配置
│   └── vite.config.js   # Vite配置
├── sql/                 # SQL脚本
│   ├── init.sql         # 建表脚本
│   └── sample_data.sql  # 示例数据
└── README.md            # 项目说明
```

## 九、开发建议

### 后端开发
- 修改代码后会自动重启（DevTools）
- 查看日志了解请求详情
- 使用Postman测试API接口

### 前端开发
- 修改代码后会热更新
- 打开浏览器开发者工具查看网络请求
- 使用Vue DevTools调试

## 十、部署建议

### 后端部署
```bash
# 打包
mvn clean package

# 运行jar包
java -jar target/tcm-science-network-1.0.0.jar
```

### 前端部署
```bash
# 构建生产版本
npm run build

# dist目录部署到Web服务器（Nginx/Apache）
```

## 联系支持

如遇到问题：
1. 检查本文档的常见问题部分
2. 查看控制台错误信息
3. 检查后端日志
4. 检查浏览器开发者工具的Network和Console面板

---

**祝您使用愉快！传承中医智慧，弘扬传统文化！** 🌿
