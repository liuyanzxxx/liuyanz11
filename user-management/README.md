# 用户管理系统

基于 Java Spring Boot + Vue3 + MySQL 的全栈用户管理系统。

## 功能

- 用户登录（JWT认证）
- 用户列表（分页 + 搜索）
- 新增用户
- 编辑用户
- 删除用户

## 环境要求

- JDK 17+
- Maven 3.8+
- Node.js 18+
- MySQL 8.0+

## 启动步骤

### 1. 初始化数据库

```bash
mysql -u root -p < sql/init.sql
```

或手动在 MySQL 客户端中执行 `sql/init.sql` 文件内容。

### 2. 配置数据库连接

编辑 `backend/src/main/resources/application.yml`，修改数据库用户名和密码：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/user_management?useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    username: root
    password: root  # 改为你的密码
```

### 3. 启动后端

```bash
cd backend
mvn spring-boot:run
```

后端启动在 `http://localhost:8080`

### 4. 启动前端

```bash
cd frontend
npm install
npm run dev
```

前端启动在 `http://localhost:5173`

### 5. 访问系统

打开浏览器访问 `http://localhost:5173`

默认管理员账号：
- 用户名：`admin`
- 密码：`admin123`

## 项目结构

```
user-management/
├── sql/                          # 数据库脚本
│   └── init.sql
├── backend/                      # Spring Boot 后端
│   ├── pom.xml
│   └── src/main/java/com/example/usermanagement/
│       ├── config/               # 配置（CORS、拦截器、分页插件）
│       ├── controller/           # 控制器
│       ├── dto/                  # 数据传输对象
│       ├── entity/               # 实体类
│       ├── interceptor/          # JWT 认证拦截器
│       ├── mapper/               # MyBatis-Plus Mapper
│       ├── service/              # 业务层
│       └── util/                 # JWT 工具类
├── frontend/                     # Vue3 前端
│   ├── src/
│   │   ├── router/               # 路由配置
│   │   ├── store/                # Pinia 状态管理
│   │   ├── utils/                # Axios 请求封装
│   │   └── views/                # 页面组件
│   ├── package.json
│   └── vite.config.js
└── README.md
```

## API 接口

| 方法   | 路径             | 说明         | 认证 |
|--------|------------------|--------------|------|
| POST   | /api/login       | 用户登录     | 否   |
| GET    | /api/users       | 用户列表分页 | 是   |
| POST   | /api/users       | 新增用户     | 是   |
| PUT    | /api/users/{id}  | 编辑用户     | 是   |
| DELETE | /api/users/{id}  | 删除用户     | 是   |
