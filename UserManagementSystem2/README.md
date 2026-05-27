# 👤 用户综合管理系统 (User Management System)

<div align="center">

![Java](https://img.shields.io/badge/Java-17-orange)
![JSP](https://img.shields.io/badge/JSP-2.3-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.0-green)
![Tomcat](https://img.shields.io/badge/Tomcat-10.0-red)
![License](https://img.shields.io/badge/License-MIT-yellow)

    面向对象软件案例分析与开发 - 实验五

[功能演示](#功能演示) · [技术架构](#技术架构) · [快速开始](#快速开始) · [实验报告](#实验报告)

</div>

---

## 📖 项目简介

本项目是一个基于 JSP + JDBC + MySQL 的用户综合管理系统，实现了用户的增删改查（CRUD）完整功能。采用经典的 MVC 三层架构设计模式，作为面向对象软件开发的实践案例。

### ✨ 项目特色

- 🎨 现代化主界面导航页 - 响应式设计，美观易用
- 📊 完整的 CRUD 功能 - 添加、查询、更新、删除用户
- 🏗️ 标准三层架构 - Entity / Model / Dbutil 清晰分层
- 🔐 数据库安全连接 - MySQL 8.0 驱动，参数完整配置
- 📱 跨平台兼容 - 支持 Windows/Linux/Mac

---

## 🎯 功能演示

### 主界面导航

系统提供统一的主界面，集成所有功能模块：

| 功能 | 图标 | 说明 |
|------|------|------|
| ➕ 添加用户 | 蓝色 | 插入新用户到数据库 |
| 👥 显示所有用户 | 绿色 | 展示全部用户列表 |
| ✏️ 更新用户信息 | 橙色 | 修改已有用户数据 |
| 🔍 查询用户 | 紫色 | 根据ID查找指定用户 |
| 🗑️ 删除用户 | 红色 | 从数据库移除用户 |

### 功能截图

#### 1️⃣ 主界面 (index.jsp)
```
访问地址: http://localhost:8080/UserManagementSystem2/
```
- 五宫格导航布局
- 彩色图标按钮
- 响应式卡片设计

#### 2️⃣ 显示所有用户 (allShow.jsp)
- 表格形式展示所有用户数据
- 包含 ID、姓名、密码字段
- 自动从数据库动态加载

#### 3️⃣ 添加用户 (insert.jsp → insertShow.jsp)
- 表单输入：ID、姓名、密码
- 提交后调用 Model.insert() 方法
- 成功提示并返回主界面

#### 4️⃣ 查询用户 (search.jsp → showUser.jsp)
- 输入用户 ID 进行查询
- 调用 Model.load() 方法
- 显示单个用户详细信息

#### 5️⃣ 更新用户 (update.jsp → updateShow.jsp)
- 输入要更新的用户 ID 及新信息
- 调用 Model.update() 方法
- 实时更新数据库记录

#### 6️⃣ 删除用户 (dele.jsp → deleShow.jsp)
- 输入要删除的用户 ID
- 调用 Model.delete() 方法
- 确认删除操作

---

## 🏗️ 技术架构

### 系统架构图

```
┌─────────────────────────────────────────┐
│           表示层 (Presentation)          │
│    JSP 页面 (index.jsp, insert.jsp...)   │
└──────────────────┬──────────────────────┘
                   │ HTTP Request
┌──────────────────▼──────────────────────┐
│         业务逻辑层 (Business Logic)      │
│         model.Model.java                 │
│   insert() / delete() / update()        │
│   load() / userSelect()                 │
└──────────────────┬──────────────────────┘
                   │ JDBC Call
┌──────────────────▼──────────────────────┐
│         数据访问层 (Data Access)         │
│       dbutil.Dbconn.java                │
│   getConnection() / closeAll()           │
└──────────────────┬──────────────────────┘
                   │ SQL Query
┌──────────────────▼──────────────────────┐
│            数据库层 (Database)           │
│     MySQL 8.0 - mydatabase.user 表       │
└─────────────────────────────────────────┘
```

### 三层架构说明

| 层次 | 包名 | 类名 | 职责 |
|------|------|------|------|
| 实体层 | `entity` | `User.java` | 用户实体类，封装属性和getter/setter |
| 模型层 | `model` | `Model.java` | 业务逻辑处理，提供CRUD方法 |
| 工具层 | `dbutil` | `Dbconn.java` | 数据库连接管理，获取/关闭连接 |

### 核心类详解

#### 1. User.java - 用户实体类
```java
public class User {
    private int id;        // 用户ID（主键）
    private String name;   // 用户姓名
    private String password; // 用户密码
    // getter & setter 方法...
}
```

#### 2. Dbconn.java - 数据库连接工具类
```java
public class Dbconn {
    public Connection getConnection() throws SQLException {
        // 加载 MySQL 8.0 驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        // 配置连接参数（包含时区、编码等）
        String url = "jdbc:mysql://localhost:3306/mydatabase?" +
                     "useUnicode=true&characterEncoding=UTF-8&" +
                     "serverTimezone=Asia/Shanghai&useSSL=false";
        
        return DriverManager.getConnection(url, "root", "password");
    }
    
    public void closeAll(Connection, Statement, ResultSet) {
        // 安全关闭所有资源...
    }
}
```

#### 3. Model.java - 业务逻辑模型类
```java
public class Model {
    public int insert(Integer id, String name, String password) { ... }
    public int update(Integer id, String name, String password) { ... }
    public int delete(Integer id) { ... }
    public User load(Integer id) { ... }                    // 根据ID查询
    public ArrayList<User> userSelect() { ... }             // 查询所有用户
}
```

---

## 📦 项目结构

```
UserManagementSystem2/
├── src/
│   └── main/
│       ├── java/                          # Java 源代码根目录
│       │   ├── dbutil/
│       │   │   └── Dbconn.java           # 数据库连接管理类
│       │   ├── entity/
│       │   │   └── User.java             # 用户实体类 (POJO)
│       │   └── model/
│       │       └── Model.java            # 数据操作模型 (DAO)
│       └── webapp/                       # Web 应用根目录
│           ├── index.jsp                # ✨ 主界面导航页 (任务2新增)
│           ├── insert.jsp               # 用户添加表单页面
│           ├── insertShow.jsp           # 添加结果展示页面
│           ├── update.jsp               # 用户更新表单页面
│           ├── updateShow.jsp           # 更新结果展示页面
│           ├── dele.jsp                 # 用户删除确认页面
│           ├── deleShow.jsp             # 删除结果展示页面
│           ├── search.jsp               # 用户查询表单页面
│           ├── showUser.jsp             # 单个用户详情页面
│           ├── allShow.jsp              # 所有用户列表页面
│           └── WEB-INF/
│               ├── web.xml              # Web 应用配置文件
│               └── lib/
│                   └── mysql-connector-java-8.0.33.jar  # MySQL驱动
├── user.sql                             # 数据库初始化脚本
├── .classpath                           # Eclipse 类路径配置
├── .project                             # Eclipse 项目描述
├── .settings/                           # Eclipse 项目设置
├── .gitignore                           # Git 忽略规则
├── LICENSE                              # 开源许可证
├── README.md                            # 项目说明文档
└── 实验报告_面向对象软件案例分析.docx     # 实验报告文档
```

---

## 🚀 快速开始

### 环境要求

| 软件 | 版本要求 | 下载地址 |
|------|----------|----------|
| JDK | 1.8 或 17+ | [Oracle JDK](https://www.oracle.com/java/technologies/downloads/) |
| Eclipse | IDE for Enterprise Java | [Eclipse Downloads](https://www.eclipse.org/downloads/) |
| Apache Tomcat | 8.5+ 或 10.0 | [Tomcat Official](https://tomcat.apache.org/) |
| MySQL Server | 5.7+ 或 8.0 | [MySQL Official](https://dev.mysql.com/downloads/) |
| MySQL Connector | 8.0.x | [Maven Central](https://mvnrepository.com/artifact/mysql/mysql-connector-java) |

### 安装步骤

#### 步骤 1: 创建数据库

打开 MySQL 客户端 (CMD / Navicat / Workbench)，执行：

```bash
mysql -u root -p < user.sql
```

或手动执行 SQL：

```sql
-- 创建数据库
CREATE DATABASE mydatabase DEFAULT CHARACTER SET gbk;
USE mydatabase;

-- 创建用户表
CREATE TABLE user (
    Id INT(11) NOT NULL AUTO_INCREMENT,
    name VARCHAR(255),
    password VARCHAR(255),
    PRIMARY KEY (Id)
) ENGINE=InnoDB DEFAULT CHARSET=gbk;

-- 插入初始数据
INSERT INTO user VALUES (1,'李国华','admin');
INSERT INTO user VALUES (2,'王老五','wlw');
INSERT INTO user VALUES (3,'张淑芳','zsf');
```

    验证数据库：
```sql
SHOW DATABASES;              -- 应该看到 mydatabase
USE mydatabase;
SELECT * FROM user;          -- 应该显示 3 条初始数据
```

#### 步骤 2: 导入项目到 Eclipse

1. 打开 Eclipse IDE
2. File → Import → General → Existing Projects into Workspace
3. 选择项目根目录: `UserManagementSystem2`
4. 点击 Finish

#### 步骤 3: 配置 Tomcat 服务器

1. Window → Preferences → Server → Runtime Environments
2. Add → Apache → Apache Tomcat v10.0
3. Browse 选择 Tomcat 安装目录
4. Finish

    配置项目的 Target Runtime：
1. 右键项目 → Properties → Targeted Runtimes
2. 勾选 Apache Tomcat v10.0
3. Apply and Close

#### 步骤 4: 配置数据库连接（如需要）

编辑 `src/main/java/dbutil/Dbconn.java` 第24行：

```java
conn = DriverManager.getConnection(url, "root", "你的密码");
```

#### 步骤 5: 运行项目

1. 右键项目 → Run As → Run on Server
2. 选择 Apache Tomcat v10.0
3. Finish
4. 浏览器自动打开: http://localhost:8080/UserManagementSystem2/

---

## 🎮 使用指南

### 访问地址

```
http://localhost:8080/UserManagementSystem2/
```

### 操作流程

#### 添加用户示例
1. 主界面点击 "➕ 添加用户"
2. 填写表单：
   ```
   用户ID: 4
   姓名: 张三
   密码: zhangsan123
   ```
3. 点击  提交
4. 查看 插入完成  提示页面

#### 查询用户示例
1. 主界面点击 "🔍 查询用户"
2. 输入用户ID: `1`
3. 点击 提交
4. 显示 李国华 的详细信息

#### 其他操作
- 更新 : 输入ID和新信息 → 提交更新
- 删除 : 输入ID → 确认删除
- 查看全部 : 直接显示所有用户列表

---

## 💾 数据库设计

### ER 图

```
┌─────────────────┐
│      user       │
├─────────────────┤
│ PK  Id (INT)    │ ◄──── 自增主键
│     name (VARCHAR)  │
│     password (VARCHAR)│
└─────────────────┘
```

### 字段说明

| 字段 | 类型 | 约束 | 说明 |
|------|------|------|------|
| Id | int(11) | PK, AUTO_INCREMENT | 用户唯一标识 |
| name | varchar(255) | NULLABLE | 用户姓名 |
| password | varchar(255) | NULLABLE | 登录密码 |

### 初始测试数据

| Id | name | password |
|----|------|----------|
| 1 | 李国华 | admin |
| 2 | 王老五 | wlw |
| 3 | 张淑芳 | zsf |

---

## 🔧 技术细节

### 关键技术点

#### 1. JDBC 连接配置 (MySQL 8.0)

```java
// 必须使用新驱动类名
Class.forName("com.mysql.cj.jdbc.Driver");

// URL 必须包含以下参数：
String url = "jdbc:mysql://localhost:3306/mydatabase?"
    + "useUnicode=true"                    // 支持Unicode字符
    + "&characterEncoding=UTF-8"            // 字符集UTF-8
    + "&serverTimezone=Asia/Shanghai"      // 时区设置（必须！）
    + "&useSSL=false"                      // 禁用SSL
    + "&allowPublicKeyRetrieval=true";     // 允许公钥检索
```

#### 2. PreparedStatement 防注入

```java
// 使用参数化查询防止SQL注入
String sql = "insert user values(?,?,?)";
ps = conn.prepareStatement(sql);
ps.setInt(1, id);          // 参数化绑定
ps.setString(2, name);
ps.setString(3, password);
a = ps.executeUpdate();
```

#### 3. 资源安全管理

```java
// 使用 try-catch-finally 确保资源释放
public void closeAll(Connection conn, Statement stat, ResultSet rs) {
    if(rs != null) try { rs.close(); } catch(...) {}
    if(stat != null) try { stat.close(); } catch(...) {}
    if(conn != null) try { conn.close(); } catch(...) {}
}
```

---

## ⚠️ 常见问题与解决方案

### Q1: ClassNotFoundException: com.mysql.cj.jdbc.Driver

    原因: MySQL 驱动包未添加到 Build Path

1. 右键 `WEB-INF/lib/mysql-connector-java-x.x.x.jar`
2. Build Path → Add to Build Path
3. Project → Clean → Build All

---

### Q2: NullPointerException: conn is null

    原因: 数据库连接失败

    排查步骤:
1. ✅ 检查 MySQL 服务是否启动（services.msc）
2. ✅ 验证数据库是否存在：`SHOW DATABASES;`
3. ✅ 确认用户名密码正确
4. ✅ 检查 JDBC URL 的 serverTimezone 参数

    快速测试连接:
```bash
mysql -u root -p -e "SELECT 1"
```

---

### Q3: 中文乱码问题

解决:
1. 数据库字符集设为 GBK 或 UTF-8
2. JDBC URL 添加: `characterEncoding=UTF-8`
3. JSP 页面设置: `<%@ pageEncoding="UTF-8"%>`

---

### Q4: 端口 8080 被占用

    解决:
```bash
# Windows 查找占用端口的进程
netstat -ano | findstr :8080

# 结束进程（替换PID）
taskkill /PID <pid号> /F

# 或修改 Tomcat 端口为 8081
# 编辑 conf/server.xml 找到 port="8080" 改为 8081
```

---

### Q5: Tomcat 10 兼容性问题

    注意: Tomcat 10 使用 Jakarta EE 规范

如果遇到 Servlet API 问题：
1. 确保使用 Dynamic Web Module 5.0
2. JSP 编译器设置为 Tomcat 默认
3. 避免在代码中直接 import javax.servlet

---

## 📊 实验报告相关

### 任务完成情况

#### ✅ 任务1: 开发环境配置 (35分)

| 步骤 | 内容 | 截图位置 | 分值 | 完成人 |
|------|------|----------|------|--------|
| 1 | 创建 Java Web 项目 | 见附录图1 | 5分 | 曹微婕 |
| 2 | 添加 MySQL 驱动包 | 见附录图2 | 5分 | 曹微婕 |
| 3 | 创建数据库及表 | 见附录图3 | 5分 | 曹微婕 |
| 4 | 导入案例代码 | 见附录图4 | 5分 | 曹微婕 |
| 5 | Tomcat 部署 | 见附录图5 | 5分 | 曹微婕 |
| 6 | 测试运行功能 | 见附录图6-11 | 10分 | 曹微婕 |

#### ✅ 任务2: 功能增量开发 (45分)

##### (1) 主界面开发过程 (40分)

    开发思路:

1. 需求分析
   - 原始系统缺少统一入口
   - 各功能页面分散，用户体验差
   - 需要一个导航中心整合所有操作

2. 方计方案
   - 采用响应式网格布局 (CSS Grid)
   - 五宫格卡片式按钮设计
   - 不同功能用不同颜色区分
   - 添加图标增强视觉效果

3. 技术实现
   ```jsp
   <!-- index.jsp 核心代码 -->
   <div class="nav-grid">
     <a href="insert.jsp" class="nav-item insert">➕ 添加用户</a>
     <a href="allShow.jsp" class="nav-item">👥 显示所有用户</a>
     <a href="update.jsp" class="nav-item update">✏️ 更新用户</a>
     <a href="search.jsp" class="nav-item search">🔍 查询用户</a>
     <a href="dele.jsp" class="nav-item delete">🗑️ 删除用户</a>
   </div>
   ```

4. 样式设计
   - CSS Flexbox/Grid 布局
   - 渐变色背景和阴影效果
   - Hover 动画过渡
   - 移动端适配 (@media query)

    功能截图:
- [主界面首页](screenshots/index.png)
- [显示所有用户](screenshots/allshow.png)
- [添加用户成功](screenshots/insert-success.png)
- [查询用户结果](screenshots/search-result.png)

**GitHub 仓库链接:** https://github.com/sky4527/用户管理系统

##### (2) 上传源码至 GitHub (5分)

✅ 已完成上传，仓库地址见上方链接。

---

#### ✅ 任务3: WBS 工作分解结构 (5分)

```
WBS - 用户综合管理系统开发项目
=====================================

1. 项目准备阶段 (2小时)
   ├── 1.1 安装配置开发环境 (30分钟)
   │   ├── 安装 JDK 17
   │   ├── 配置 Eclipse IDE
   │   └── 安装 Tomcat 10.0
   ├── 1.2 安装配置数据库 (30分钟)
   │   ├── 安装 MySQL 8.0
   │   ├── 创建数据库和表
   │   └── 插入测试数据
   └── 1.3 准备项目资料 (60分钟)
       ├── 下载 MySQL 驱动包
       ├── 整理老师提供的源码
       └── 学习理解现有代码结构

2. 任务1实施阶段 (3小时)
   ├── 2.1 创建Web项目 (20分钟)
   ├── 2.2 配置驱动包 (15分钟)
   ├── 2.3 导入源代码 (30分钟)
   ├── 2.4 解决编译错误 (45分钟)
   │   ├── 修复包结构问题
   │   ├── 调整JSP文件位置
   │   └── 配置Build Path
   ├── 2.5 部署Tomcat (20分钟)
   └── 2.6 测试运行调试 (50分钟)
       ├── 解决数据库连接问题
       ├── 升级MySQL驱动版本
       └── 验证CRUD功能

3. 任务2增量开发阶段 (2小时)
   ├── 3.1 设计主界面原型 (30分钟)
   ├── 3.2 编写index.jsp页面 (40分钟)
   │   ├── HTML结构搭建
   │   ├── CSS样式编写
   │   └── 响应式布局实现
   ├── 3.3 整合功能模块 (20分钟)
   └── 3.4 测试优化 (30分钟)

4. 文档整理阶段 (1小时)
   ├── 4.1 编写README文档 (20分钟)
   ├── 4.2 准备实验报告 (25分钟)
   └── 4.3 上传GitHub (15分钟)

=====================================
总工时: 约 8 小时
---
## 📝 实验总结

### 个人承担的工作

在本实验项目中，我主要承担了以下工作：

1.   开发环境部署      
   - 完成 Eclipse + Tomcat 10.0 + MySQL 8.0 的安装配置
   - 解决了 Java Web 项目的创建和配置问题
   - 处理了 Maven 风格项目结构的调整

2. 数据库配置与优化      
   - 创建并初始化 mydatabase 数据库
   - 解决了 MySQL 8.0 与旧版驱动的兼容性问题
   - 优化了 JDBC 连接参数配置（时区、编码等）

3. 核心功能开发            
   - 开发了系统的主界面导航页面 (index.jsp)
   - 实现了现代化的 UI 设计和交互体验
   - 整合了所有 CRUD 功能模块

4. 问题排查与解决      
   - 定位并修复了 `NullPointerException` 异常
   - 升级 MySQL Connector 版本从 5.1.49 到 8.0.33
   - 调整了项目文件结构以符合 Maven 标准

5. 文档与版本管理      
   - 编写了详细的项目 README 文档
   - 创建了规范的 .gitignore 和 LICENSE
   - 完成了 GitHub 仓库的创建和代码上传

### 收获与体会

通过本次实验，我获得了以下收获：

#### 技术层面：

1. 深入理解了 MVC 三层架构      
   - Entity 层负责数据封装
   - Model 层处理业务逻辑
   - Dbconn 层管理数据访问
   - 各层职责清晰，便于维护和扩展

2. 掌握了 JDBC 数据库编程      
   -学会了 PreparedStatement 防止 SQL 注入
   - 理解了数据库连接池的概念
   - 掌握了资源的正确释放方式

3. 熟悉了 Java Web 开发流程         
   - Dynamic Web Project 的创建和配置
   - JSP 页面的开发和调试
   - Tomcat 服务器的部署和管理

4. 解决了实际开发中的问题      
   - MySQL 版本兼容性问题
   - 字符编码乱码问题
   - 项目构建路径配置问题

#### 工程素养层面：

1. 团队协作能力      
   - 学会了合理分配任务
   - 掌握了 Git 版本控制的基本操作

2. 文档编写能力      
   - 能够编写清晰的技术文档
   - 学会了 WBS 工作分解的方法
   - 掌握了实验报告的规范格式

3. 问题分析与解决能力   
   - 遇到异常能根据错误信息定位问题
   - 学会了查阅官方文档和社区资源
   - 培养了独立解决问题的信心

#### 对面向对象的理解：

本实验让我深刻体会到面向对象编程的优势：
- 封装性: User 类封装了用户的所有属性和方法
- 继承性: 可以基于现有类扩展新功能
- 多态性: Model 类的多种数据处理方法体现了多态思想
- 可维护性: 三层架构使代码易于理解和修改

### 遇到的困难与解决方案

| 困难 | 解决方案 | 经验总结 |
|------|----------|----------|
| MySQL 8.0 连接失败 | 升级驱动到 8.0.33，添加必要URL参数 | 注意版本匹配，查阅官方文档 |
| 项目结构混乱 | 重新组织为 Maven 标准结构 | 先了解规范再动手 |
| JSP 页面 500 错误 | 检查导入路径和包名 | 仔细看异常堆栈信息 |
| 中文乱码 | 统一 UTF-8 编码，设置 JDBC 参数 | 编码问题要从头到尾一致 |

### 未来改进方向

如果时间允许，我希望继续完善以下功能：

1. 增加登录验证模块
   - 用户登录/登出功能
   - Session 会话管理
   - 权限控制

2. 优化用户体验
   - AJAX 异步请求，避免整页刷新
   - 表单前端验证
   - 操作成功/失败的友好提示

3. 增强安全性
   - 密码加密存储 (MD5/BCrypt)
   - 防 CSRF 攻击
   - SQL 注入防护加强

4. 完善功能
   - 用户数据分页显示
   - 模糊搜索功能
   - 数据导出 Excel/PDF

---

## 📚 参考资料

- [JSP 官方教程](https://docs.oracle.com/javaee/7/tutorial/jsf-intro.htm)
- [JDBC API 文档](https://docs.oracle.com/javase/8/docs/technotes/guides/jdbc/)
- [MySQL 8.0 参考手册](https://dev.mysql.com/doc/refman/8.0/en/)
- [Apache Tomcat 10 文档](https://tomcat.apache.org/tomcat-10.0-doc/)
- [Maven 项目结构规范](https://maven.apache.org/guides/introduction/introduction-to-the-standard-directory-layout.html)

---

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

---

## 📧 联系方式

- 课程名称: 面向对象程序设计  
- 实验名称: 实验五 - 面向对象软件案例分析与开发
- 指导教师: 代租华 老师 
- 完成日期: 2026年5月27日  

---

<div align="center">

⭐ 如果这个项目对你有帮助，请给一个 Star！⭐

Made with ❤️ by [Your Team Name]

</div>