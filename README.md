# CampusRes — 校园上网指南资源库

> 一站式解决大学生上网刚需的资源共享平台 — Steam、加速器、BT 种子、GitHub、API 对接……你想要的这里都有。

基于 **Java Servlet + MySQL + 原生前端（Bootstrap 5）** 构建的轻量级全栈 Web 应用，支持资源上传下载、教程文章、用户权限与管理员后台。

---

## 目录

- [功能特性](#功能特性)
- [技术栈](#技术栈)
- [项目结构](#项目结构)
- [环境要求](#环境要求)
- [快速开始](#快速开始)
- [数据库配置](#数据库配置)
- [部署说明](#部署说明)
- [API 接口文档](#api-接口文档)
- [默认账号](#默认账号)
- [常见问题](#常见问题)
- [许可证](#许可证)

---

## 功能特性

### 用户系统
- 用户注册 / 登录 / 登出
- 密码使用 **BCrypt** 加盐哈希存储，杜绝明文泄露
- 基于 **HttpSession** 的会话管理
- 角色区分：普通用户（`user`） / 管理员（`admin`）

### 资源市场
- 资源列表：支持**分页**、**关键词搜索**、**分类筛选**、**按最新/下载量排序**
- 资源详情页：展示标题、描述、分类、文件大小、上传者、下载次数
- 资源上传：登录用户可上传文件，单文件最大 **50MB**
- 资源下载：点击即下载，自动累计下载次数
- 支持的文件类型：`zip / rar / 7z / pdf / png / jpg / jpeg / gif / txt / md / exe / msi / apk`

### 教程课堂
- 技术文章列表，支持按分类筛选
- 文章详情页，自动累计浏览量
- 文章内容支持 Markdown 格式

### 管理员后台
- 用户管理：查看所有注册用户、删除普通用户（不可删除管理员）
- 资源管理：删除违规资源（同时删除服务器上的物理文件）
- 仅 `admin` 角色可访问，后端做了权限校验

### 数据统计
- 首页展示资源总数、教程文章数、注册用户数

---

## 技术栈

| 层级 | 技术 | 版本 |
|------|------|------|
| 后端语言 | Java | JDK 1.8+ |
| Web 框架 | Java Servlet | 4.0 |
| 构建工具 | Maven | 3.x |
| 数据库 | MySQL | 8.0+ |
| 数据库驱动 | mysql-connector-java | 8.0.33 |
| 密码加密 | jBCrypt | 0.4 |
| JSON 处理 | Gson | 2.10.1 |
| 前端 UI | Bootstrap | 5.3.3 |
| 图标库 | Bootstrap Icons | 1.11.3 |
| 打包格式 | WAR | — |
| 运行容器 | Apache Tomcat | 9.x（推荐） |

---

## 项目结构

```
CampusRes/
├── pom.xml                          # Maven 配置
├── init.sql                         # 数据库初始化脚本（推荐使用）
├── campus_resources.sql             # 完整数据库导出（含示例数据）
├── README.md
└── src/main/
    ├── java/com/campus/
    │   ├── servlet/                 # 所有 Servlet（控制器层）
    │   │   ├── LoginServlet.java        # POST /api/login
    │   │   ├── RegisterServlet.java     # POST /api/register
    │   │   ├── LogoutServlet.java       # GET  /api/logout
    │   │   ├── CurrentUserServlet.java  # GET  /api/user/current
    │   │   ├── ResourceServlet.java     # /api/resources/*  （列表/详情/上传/下载）
    │   │   ├── ArticleServlet.java      # /api/articles/*   （列表/详情）
    │   │   ├── CategoryListServlet.java # GET  /api/resources/categories
    │   │   ├── StatsServlet.java        # GET  /api/stats
    │   │   ├── AdminUserServlet.java    # /api/admin/users/*
    │   │   ├── AdminResourceServlet.java# /api/admin/resources/*
    │   │   └── TestServlet.java
    │   └── util/
    │       ├── DBUtil.java          # 数据库连接工具
    │       └── Result.java          # 统一响应封装
    └── webapp/
        ├── index.html               # 首页
        ├── css/style.css            # 全局样式
        ├── js/
        │   ├── api.js               # 统一 API 请求封装（fetch）
        │   └── common.js            # 公共组件（导航栏/页脚/Toast/工具函数）
        ├── pages/
        │   ├── login.html           # 登录页
        │   ├── register.html        # 注册页
        │   ├── resources.html       # 资源列表页
        │   ├── resource-detail.html # 资源详情页
        │   ├── articles.html        # 文章列表页
        │   ├── article-detail.html  # 文章详情页
        │   ├── upload.html          # 资源上传页
        │   └── admin/
        │       ├── users.html       # 管理员 - 用户管理
        │       └── resources.html   # 管理员 - 资源管理
        └── WEB-INF/
            └── web.xml              # Web 应用配置
```

---

## 环境要求

在开始之前，请确保你的开发环境满足以下条件：

- **JDK** 1.8 或更高版本
- **Maven** 3.6+
- **MySQL** 8.0+（5.7 理论上也可，但推荐 8.0）
- **Tomcat** 9.x（Servlet 4.0 容器；Tomcat 10 改用了 Jakarta 命名空间，不兼容）
- 现代浏览器（Chrome / Edge / Firefox）

---

## 快速开始

### 第一步：克隆或下载项目

```bash
# 如果使用 Git
git clone <你的仓库地址>
cd CampusRes
```

### 第二步：初始化数据库

方式一（推荐，干净初始化）：

```bash
mysql -u root -p < init.sql
```

方式二（含示例数据和文章）：

```bash
mysql -u root -p < campus_resources.sql
```

两种方式都会创建名为 `campus_resources` 的数据库。

### 第三步：修改数据库连接配置

打开 `src/main/java/com/campus/util/DBUtil.java`，根据你的 MySQL 账号修改：

```java
private static final String URL = "jdbc:mysql://localhost:3306/campus_resources?useSSL=false&serverTimezone=Asia/Shanghai&characterEncoding=utf-8";
private static final String USER = "你的用户名";
private static final String PASSWORD = "你的密码";
```

> 默认配置为用户名 `peter`、密码 `peter`，请务必改成你自己的。

### 第四步：构建项目

```bash
mvn clean package
```

构建成功后，会在 `target/` 目录下生成 `demo-1.0-SNAPSHOT.war`。

### 第五步：部署到 Tomcat

将 `target/demo-1.0-SNAPSHOT.war` 复制到 Tomcat 的 `webapps/` 目录下，启动 Tomcat：

```bash
# Windows
cd %CATALINA_HOME%\bin
startup.bat

# Linux / macOS
cd $CATALINA_HOME/bin
./startup.sh
```

### 第六步：访问应用

打开浏览器访问：

```
http://localhost:8080/demo-1.0-SNAPSHOT/
```

> 上下文路径为 `/demo-1.0-SNAPSHOT`，前端通过 `<meta name="ctx">` 标签自动适配。

---

## 数据库配置

### 数据表概览

| 表名 | 说明 | 关键字段 |
|------|------|----------|
| `users` | 用户表 | id, username(唯一), password(BCrypt), role, created_at |
| `categories` | 分类表 | id, name, sort_order |
| `resources` | 资源表 | id, title, description, category_id, file_path, file_size, original_name, download_count, uploader_id, created_at |
| `articles` | 文章表 | id, title, content(Markdown), category_id, author_id, view_count, created_at |

### 预设分类

| ID | 分类名称 | 排序 |
|----|----------|------|
| 1 | Steam 相关 | 1 |
| 2 | VPN与加速器 | 2 |
| 3 | BT/种子与下载 | 3 |
| 4 | GitHub 与开源 | 4 |
| 5 | API 对接实战 | 5 |
| 6 | 其他工具 | 6 |

### 外键关系

- `resources.category_id` → `categories.id`
- `resources.uploader_id` → `users.id`
- `articles.category_id` → `categories.id`
- `articles.author_id` → `users.id`

---

## 部署说明

### 上下文路径

项目默认的上下文路径是 `/demo-1.0-SNAPSHOT`（由 WAR 包名决定）。所有前端页面的 `<head>` 中都包含：

```html
<meta name="ctx" content="/demo_1_0_SNAPSHOT_war">
```

`js/api.js` 会读取该 meta 标签来拼接 API 请求地址。如果你修改了 WAR 包名或部署路径，请同步修改所有 HTML 页面中的 `content` 值。

### 文件上传目录

上传的文件保存在 Web 应用根目录下的 `uploads/` 文件夹中（由 `getServletContext().getRealPath("/uploads/")` 动态获取）。

> 注意：重新部署 WAR 包时，`uploads/` 目录会被覆盖删除。如需持久化保存上传文件，建议将上传目录改为 Tomcat 外部的绝对路径，或配置 Tomcat 的 `antiResourceLocking`。

### 生产环境建议

1. 将 `DBUtil.java` 中的硬编码数据库密码改为读取外部配置文件或环境变量
2. 配置 HTTPS
3. 上传目录迁移到 Web 容器之外
4. 考虑使用连接池（如 HikariCP）替代 `DriverManager`
5. 为 `/api/admin/*` 配置更严格的访问日志

---

## API 接口文档

所有接口返回统一的 JSON 格式：

```json
{
  "code": 200,
  "message": "success",
  "data": { ... }
}
```

| code | 含义 |
|------|------|
| 200 | 成功 |
| 400 | 参数错误 |
| 401 | 未登录 |
| 403 | 权限不足 |
| 404 | 资源不存在 |
| 500 | 服务器内部错误 |

### 认证相关

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| POST | `/api/register` | 用户注册 | 公开 |
| POST | `/api/login` | 用户登录 | 公开 |
| GET | `/api/logout` | 退出登录 | 登录用户 |
| GET | `/api/user/current` | 获取当前登录用户信息 | 登录用户 |

**注册请求体：**
```json
{ "username": "testuser", "password": "123456" }
```

**登录请求体：**
```json
{ "username": "testuser", "password": "123456" }
```

**登录成功响应：**
```json
{
  "code": 200,
  "message": "success",
  "data": { "id": 1, "username": "testuser", "role": "user" }
}
```

### 分类

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/resources/categories` | 获取全部分类列表 | 公开 |

### 资源

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/resources` | 资源列表（分页/搜索/分类/排序） | 公开 |
| GET | `/api/resources/{id}` | 资源详情 | 公开 |
| GET | `/api/resources/{id}/download` | 下载资源文件 | 公开 |
| POST | `/api/resources` | 上传资源（multipart/form-data） | 登录用户 |

**资源列表查询参数：**

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| `page` | int | 1 | 页码 |
| `size` | int | 10 | 每页条数 |
| `keyword` | string | — | 标题关键词搜索 |
| `categoryId` | int | — | 分类 ID 筛选 |
| `sort` | string | latest | 排序方式：`latest`（最新）/ `downloads`（下载量） |

**上传资源表单字段：**

| 字段 | 类型 | 必填 | 说明 |
|------|------|------|------|
| `title` | string | 是 | 资源标题 |
| `description` | string | 否 | 资源描述 |
| `categoryId` | int | 是 | 分类 ID |
| `file` | file | 是 | 上传的文件（最大 50MB） |

### 文章

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/articles` | 文章列表（可按 categoryId 筛选） | 公开 |
| GET | `/api/articles/{id}` | 文章详情（自动 +1 浏览量） | 公开 |

### 统计

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/stats` | 获取平台统计数据 | 公开 |

**响应示例：**
```json
{
  "code": 200,
  "message": "success",
  "data": { "resourceCount": 10, "articleCount": 3, "userCount": 50 }
}
```

### 管理员 - 用户管理

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/users` | 获取所有用户列表 | 管理员 |
| DELETE | `/api/admin/users/{id}` | 删除用户（不能删除管理员） | 管理员 |

### 管理员 - 资源管理

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| DELETE | `/api/admin/resources/{id}` | 删除资源（同时删除物理文件） | 管理员 |

---

## 默认账号

使用 `campus_resources.sql` 导入时，包含以下测试账号：

| 用户名 | 密码 | 角色 |
|--------|------|------|
| `consider` | （已加密，需自行重置） | admin |
| `consider2` | （已加密，需自行重置） | user |

> 出于安全考虑，SQL 中的密码均为 BCrypt 哈希。如需创建自己的管理员账号，可先注册一个普通用户，然后在数据库中执行：
>
> ```sql
> UPDATE users SET role = 'admin' WHERE username = '你的用户名';
> ```

---

## 常见问题

### Q: 启动后页面能打开但所有 API 请求失败？

检查以下几点：
1. MySQL 服务是否启动
2. `DBUtil.java` 中的数据库用户名密码是否正确
3. 数据库 `campus_resources` 是否已创建
4. 浏览器 F12 控制台查看具体错误信息

### Q: 上传文件时报 "不支持的文件类型"？

项目只允许以下扩展名：`zip / rar / 7z / pdf / png / jpg / jpeg / gif / txt / md / exe / msi / apk`。如需添加更多类型，修改 `ResourceServlet.java` 中的 `ALLOWED_EXT` 集合。

### Q: 上传大文件时报错？

默认单文件最大 50MB（`@MultipartConfig(maxFileSize = 52428800)`）。如需调整，修改 `ResourceServlet.java` 类上的注解参数，同时可能需要调整 Tomcat 的 `maxPostSize` 配置。

### Q: 重新部署后上传的文件不见了？

上传文件保存在 Web 应用解压目录中，重新部署 WAR 会覆盖该目录。建议将上传目录改为外部绝对路径。

### Q: Tomcat 10 部署后 404？

Tomcat 10 及以上版本使用 `jakarta.servlet` 命名空间，而本项目使用 `javax.servlet`（Servlet 4.0）。请使用 **Tomcat 9.x**。

---

## 许可证

本项目为课程学习项目，仅供学习交流使用。
