# 校园通行码预约管理系统

本项目是 Java Web 课程设计，采用 Jakarta Servlet、JSP、JDBC 和
openGauss 实现校园访客预约、预约审核、通行码展示以及后台管理功能。

## 开发环境

| 软件 | 项目使用版本 |
| --- | --- |
| JDK | JDK 25 Loom EA (`25-loom+1-11`) |
| Tomcat | Apache Tomcat 11.0.22 |
| 数据库 | openGauss 6.0.0 |
| IDE | IntelliJ IDEA 2025.3 |
| 构建工具 | Maven Wrapper |

Windows x64 环境包位于 [`tools`](tools) 目录：

- `apache-tomcat-11.0.22-windows-x64.zip`
- `jdk-25-loom-windows-x64.zip`

JDK 压缩包使用 Git LFS 保存。首次克隆前请安装 Git LFS，克隆后执行：

```powershell
git lfs install
git lfs pull
```

也可以从官方网站自行下载兼容版本：

- [Apache Tomcat](https://tomcat.apache.org/download-11.cgi)
- [OpenJDK](https://jdk.java.net/)

## 项目功能

- 手机端预约申请、历史预约查询和通行码展示
- 社会公众预约自动审核
- 公务预约部门审核
- 管理员、部门、预约和审计日志管理
- 学校管理员、部门管理员、系统管理员和审计管理员权限分离
- SM3 密码摘要与密码复杂度校验
- SM4 身份证号、手机号加密
- HMAC-SM3 查询索引和审计日志完整性保护
- 姓名、身份证号和手机号脱敏
- 登录失败锁定、密码有效期和会话超时策略

## 目录结构

```text
campus-pass
├─ database                    openGauss 建表、初始化和验证脚本
├─ src/main/java               Java 后端源码
│  └─ com/campus/pass
│     ├─ audit                 安全审计
│     ├─ common                配置和数据库连接
│     ├─ security              国密、脱敏和权限控制
│     └─ web                   Web 过滤器
├─ src/main/resources          非敏感配置
├─ src/main/webapp             JSP、CSS 和 JavaScript 页面
├─ src/test/java               单元测试和数据库集成测试
├─ tools                       JDK 和 Tomcat 环境包
└─ pom.xml                     Maven 依赖及构建配置
```

## 数据库初始化

1. 启动 openGauss。
2. 创建数据库 `campus_pass` 和专用用户 `javaweb_user`。
3. 按顺序执行：

```text
database/01_schema.sql
database/02_seed.sql
database/03_verify.sql
```

脚本会创建9张核心表，并初始化4类管理员角色、权限和基础部门数据。
初始化脚本可重复执行，不会重复插入基础数据。

## 环境变量

项目不会把数据库密码和国密密钥写入 Git。运行前需要设置以下 Windows
用户环境变量：

```text
CAMPUS_DB_URL=jdbc:postgresql://localhost:15432/campus_pass
CAMPUS_DB_USERNAME=javaweb_user
CAMPUS_DB_PASSWORD=替换为本机数据库密码
CAMPUS_SM4_KEY_HEX=32位十六进制随机密钥
CAMPUS_HMAC_KEY_HEX=64位十六进制随机密钥
```

设置后需要重新启动 IntelliJ IDEA，使 Tomcat 读取新的环境变量。

## 构建与测试

Windows PowerShell：

```powershell
.\mvnw.cmd clean package
```

构建成功后生成：

```text
target/campus-pass.war
```

当前测试覆盖密码安全、SM4加解密、HMAC-SM3、隐私脱敏、登录安全策略、
权限分离、数据库表结构和审计日志。

## IDEA 运行

1. 使用 IDEA 打开项目根目录。
2. 将项目 SDK 设置为 JDK 25。
3. 添加 Tomcat 11 本地服务器。
4. 部署 `campus-pass:war exploded`。
5. 启动后访问：

```text
http://localhost:8080/campus-pass/
```

## 安全说明

- 不要把真实密码或密钥写入 `config.properties`、README 或聊天记录。
- 不要提交 `target`、WAR、IDEA 临时部署目录和本机数据库文件。
- 团队成员应分别使用自己的数据库账号，避免共享高权限管理员账号。
