# 超市进销存与销售管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/57942) · [GitHub](https://github.com/ouyangxiaobai/supermarket-stock-boot) · [Gitee](https://gitee.com/asdfasdasdfe/supermarket-stock-boot)

项目覆盖商品分类、进货库存、销售与客户管理。部分后端命名沿用原工程的 Drug 前缀，阅读商品、库存和销售逻辑时分别查看 DrugController、DrugStockController 和 DrugSalesController。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 系统入口

![系统入口](docs/1.jpg)

### 运营概览

![运营概览](docs/2.jpg)

### 商品信息

![商品信息](docs/3.jpg)

### 库存维护

![库存维护](docs/4.jpg)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 10 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE supermarket CHARACTER SET utf8mb4;
USE supermarket;
SOURCE schema.sql;
~~~

## 部署应用

编辑 [数据库配置](src/main/resources/application.properties)，使用 JDK 8 和 Maven 导入项目，运行 cn.tedu.drug.DiemsApplication。默认端口为 8888，启动后检查应用上下文路径。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

请勿将本机数据库口令提交到仓库。

## 功能检查

录入测试商品并登记入库，完成一笔模拟销售，核对库存扣减、销售数量和客户记录。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
json-lib-2.4-jdk15.jar
spring-boot-starter-log4j-1.3.0.RELEASE.jar
spring-boot-starter-log4j2-2.0.0.RELEASE.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
