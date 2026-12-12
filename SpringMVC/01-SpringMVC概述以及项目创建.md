# 1. SpringMVC 概述

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260307170905344-2099067473.png)

SpringMVC 属于 SpringFrameWork 的后续产品，已经融合在 SpringWebFlow 里面。Spring 框架提供了构建Web 应用程序的全功能 MVC 模块。使用 Spring 可插入的 MVC 架构，从而在使用 Spring 进行 WEB 开发时，可以选择使用 Spring 的 Spring MVC 框架或集成其他 MVC 开发框架，如 Struts1（现在一般不用），Struts2（一般老项目使用）等等。

- M（Model）：模型层，DAO封装，常用框架：MyBatis
- V（View）：视图层，常用技术：HTML、CSS、JavaScript、JSP 等
- C（Controller）控制层：Servlet 封装，常用框架：SpringMVC

SpringMVC 是 Spring 为展现层提供的基于 MVC 设计理念的优秀 WEB 框架，是目前最主流的 MVC 框架之一。 

SpringMVC 通过一套注解，可以让普通的 JAVA 类成为 Contrllor 控制器，无需继承 Servlet，实现了控制层和Servlet 之间的解耦。 

SpringMVC 支持 Rest 风格的 URL 写法。 

SpringMVC 采用了松耦合，可热插的主键结构，比其他的框架更具扩展性和灵活性。 



# 2. SpringMVC 项目搭建

## 2.1 创建普通的 maven 项目

![Snipaste_2026-03-22_18-59-40](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190124109-2084698807.png)

创建完成后，默认的项目结构为：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190226001-1966065732.png)

## 2.2 添加 resources 目录

在 src/main 目录下创建 resources 目录：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190400554-458243475.png)



## 2.3 添加 Web 模块




![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190658118-964587445.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190821876-909301020.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322190843841-1089746380.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191524109-1882687814.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191618622-1264808862.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191650276-391968511.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191748843-1073973967.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191823656-1639053090.png)

完成后项目结构变为：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322191852962-689527327.png)

## 2.4 pom.xml

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
  xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
  <modelVersion>4.0.0</modelVersion>

  <groupId>com.arc</groupId>
  <artifactId>SpringMVC</artifactId>
  <version>1.0-SNAPSHOT</version>
  <packaging>war</packaging>

  <repositories>
    <repository>
      <id>aliyunmaven</id>
      <name>阿里云公共仓库</name>
      <url>https://maven.aliyun.com/repository/public</url>
      <releases>
        <enabled>true</enabled>
      </releases>
      <snapshots>
        <enabled>false</enabled>
      </snapshots>
    </repository>
  </repositories>

  <properties>
    <jdk.version>1.8</jdk.version>
    <spring.version>5.3.39</spring.version>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    <project.reporting.outputEncoding>UTF-8</project.reporting.outputEncoding>
  </properties>

  <dependencies>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-context</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-aspects</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>aopalliance</groupId>
      <artifactId>aopalliance</artifactId>
      <version>1.0</version>
    </dependency>
    <dependency>
      <groupId>com.alibaba</groupId>
      <artifactId>druid</artifactId>
      <version>1.1.24</version>
    </dependency>
    <dependency>
      <groupId>mysql</groupId>
      <artifactId>mysql-connector-java</artifactId>
      <version>8.0.33</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-jdbc</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-tx</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-orm</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-web</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-webmvc</artifactId>
      <version>${spring.version}</version>
    </dependency>
    <dependency>
      <groupId>javax.servlet</groupId>
      <artifactId>javax.servlet-api</artifactId>
      <version>4.0.1</version>
      <scope>provided</scope>
    </dependency>
    <dependency>
      <groupId>javax.servlet.jsp</groupId>
      <artifactId>javax.servlet.jsp-api</artifactId>
      <version>2.3.3</version>
      <scope>provided</scope>
    </dependency>
    <dependency>
      <groupId>org.apache.logging.log4j</groupId>
      <artifactId>log4j-slf4j2-impl</artifactId>
      <version>2.25.3</version>
    </dependency>
    <dependency>
      <groupId>org.projectlombok</groupId>
      <artifactId>lombok</artifactId>
      <version>1.18.44</version>
      <scope>provided</scope>
    </dependency>
    <dependency>
      <groupId>org.junit.jupiter</groupId>
      <artifactId>junit-jupiter-api</artifactId>
      <version>5.14.3</version>
      <scope>test</scope>
    </dependency>
    <dependency>
      <groupId>org.springframework</groupId>
      <artifactId>spring-test</artifactId>
      <version>${spring.version}</version>
      <scope>test</scope>
    </dependency>
  </dependencies>

  <build>
    <resources>
      <resource>
        <directory>src/main/java</directory>
        <includes>
          <include>**/*.xml</include>
          <include>**/*.properties</include>
        </includes>
        <filtering>true</filtering>
      </resource>
      <resource>
        <directory>src/main/resources</directory>
        <filtering>true</filtering>
      </resource>
    </resources>
    <plugins>
      <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-compiler-plugin</artifactId>
        <version>3.13.0</version>
        <executions>
          <execution>
            <phase>compile</phase>
            <goals>
              <goal>compile</goal>
            </goals>
          </execution>
        </executions>
        <configuration>
          <skip>true</skip>
          <source>${jdk.version}</source>
          <target>${jdk.version}</target>
          <encoding>${project.build.sourceEncoding}</encoding>
        </configuration>
      </plugin>
      <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-resources-plugin</artifactId>
        <version>3.3.1</version>
        <configuration>
          <encoding>${project.build.sourceEncoding}</encoding>
        </configuration>
      </plugin>
      <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-shade-plugin</artifactId>
        <version>3.6.0</version>
        <executions>
          <execution>
            <phase>package</phase>
            <goals>
              <goal>shade</goal>
            </goals>
            <configuration>
              <filters>
                <filter>
                  <artifact>*:*</artifact>
                  <excludes>
                    <exclude>META-INF/*.SF</exclude>
                    <exclude>META-INF/*.DSA</exclude>
                    <exclude>META-INF/*.RSA</exclude>
                  </excludes>
                </filter>
              </filters>
              <!--
              <transformers>
                  <transformer implementation="org.apache.maven.plugins.shade.resource.ManifestResourceTransformer">
                      <mainClass>com.your.package.main.class</mainClass>
                  </transformer>
              </transformers>
              -->
            </configuration>
          </execution>
        </executions>
      </plugin>
    </plugins>
  </build>

</project>
```

## 2.5 添加 Tomcat 运行环境

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322201644448-245897094.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322201723511-191477289.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322202148961-787439086.png)



把本项目部署到 Tomcat 容器中：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322202322555-908764157.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322202401111-939162754.png)

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322202512070-397758005.png)



## 2.6 删除 maven 自动生成的两个类

删除：

- src/main/java/com/arc/App.java
- src/test/java/com/arc/AppTest.java

目录结构变为：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322203909278-2010137139.png)



# 3. 传统 Servlet 测试

在 src/main/webapp 目录下创建 first.jsp，内容如下：

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    this is first.jsp
</body>
</html>
```

创建 MyServlet 类：

```java
package com.arc.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/myServlet.do")
public class MyServlet extends HttpServlet {

    @Override
    public void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("first.jsp").forward(request, response);
    }

}
```

启动 tomcat：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322204134473-1290368274.png)

访问：`http://localhost:8080/SpringMVC_war_exploded/myServlet.do`

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260322204253189-1834420265.png)

# 4. SpingMVC 框架搭建

在 web.xml 中配置 DispatcherServlet：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<web-app xmlns="http://xmlns.jcp.org/xml/ns/javaee"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://xmlns.jcp.org/xml/ns/javaee http://xmlns.jcp.org/xml/ns/javaee/web-app_4_0.xsd"
         version="4.0">

    <!-- 配置 DispatcherServlet -->
    <servlet>
        <servlet-name>dispatcherServlet</servlet-name>
        <servlet-class>org.springframework.web.servlet.DispatcherServlet</servlet-class>
        <!--
            配置初始化参数，读取 SpringMVC 的核心配置文件的位置和名称
            如果不配置，SpringMVC 会到一个默认路径下读取默认名称的 xml 配置文件
            默认路径为：/WEB-INF/
            默认配置文件名为：${servlet-name}-servlet.xml
            不推荐使用默认的方式，建议手动的指定一个配置文件
        -->
        <init-param>
            <param-name>contextConfigLocation</param-name>
            <param-value>classpath:springmvc.xml</param-value>
        </init-param>
        <!-- 启动立即初始化 Servlet -->
        <load-on-startup>1</load-on-startup>
    </servlet>

    <!--
        配置 dispatcherServlet 映射路径
        /：包含全部的 servlet，JSP 除外，即只要请求的不是 jsp，就会过 DispatcherServlet 这个前端控制器
    -->
    <servlet-mapping>
        <servlet-name>dispatcherServlet</servlet-name>
        <url-pattern>/</url-pattern>
    </servlet-mapping>

</web-app>
```

在 resources 目录下添加 SpringMVC 核心文件 springmvc.xml：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<beans xmlns="http://www.springframework.org/schema/beans"
       xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
       xmlns:p="http://www.springframework.org/schema/p"
       xmlns:c="http://www.springframework.org/schema/c"
       xmlns:util="http://www.springframework.org/schema/util"
       xmlns:context="http://www.springframework.org/schema/context"
       xmlns:aop="http://www.springframework.org/schema/aop"
       xmlns:tx="http://www.springframework.org/schema/tx"
       xsi:schemaLocation="http://www.springframework.org/schema/beans
       http://www.springframework.org/schema/beans/spring-beans.xsd
       http://www.springframework.org/schema/util
       http://www.springframework.org/schema/util/spring-util.xsd
       http://www.springframework.org/schema/context
       http://www.springframework.org/schema/context/spring-context.xsd
       http://www.springframework.org/schema/tx
       http://www.springframework.org/schema/tx/spring-tx.xsd
       http://www.springframework.org/schema/aop
       http://www.springframework.org/schema/aop/spring-aop.xsd">

    <!-- 扫描的包 -->
    <context:component-scan base-package="com.arc"/>

    <!-- 配置视图解析器 -->
    <bean class="org.springframework.web.servlet.view.InternalResourceViewResolver">
        <property name="prefix" value="/WEB-INF/view"/>
        <property name="suffix" value=".jsp"/>
    </bean>

</beans>
```

在 resources 目录下添加 log4j2.xml：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Configuration status="INFO">
    <Appenders>
        <Console name="Console" target="SYSTEM_OUT">
            <PatternLayout pattern="%d{YYYY-MM-dd HH:mm:ss} [%t] %-5p %c{1}:%L - %msg%n" />
        </Console>
    </Appenders>
    <Loggers>
        <Root level="info">
            <AppenderRef ref="Console" />
        </Root>
    </Loggers>
</Configuration>
```

在 webapp/WEB-INF/view 目录下新建 first.jsp：

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
    this is first.jsp
</body>
</html>
```

Controller 层代码 FirstController：

```java
package com.arc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/arc")
public class FirstController {

    /**
     * @return 返回页面要跳转的路径
     */
    @RequestMapping("/firstController.do")
    public String firstController() {
        System.out.println("this is firstController");
        /*
         * 当类的注释上有 @RequestMapping 注解后
         * return "first.jsp" 代表返回一个相对路径，即当前这个方法所在的目录，方法所在的目录是类的注释上的 @RequestMapping 中的路径 /arc
         *   所以绝对路径为 /arc/first.jsp
         * return "/first.jsp" 代表返回一个绝对路径，/first.jsp 就是 webapp 目录下的 first.jsp
         */
        return "first";
    }

}
```

整体项目结构：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260324215020042-930437861.png)



确定访问路径：

1. 确定 base-url

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260324215134793-1175785196.png)

base-url 为：`http://localhost:8080/SpringMVC_war_exploded/`

2. 添加 Controller 类上 @RequestMapping 注解中的路径，添加后为：`http://localhost:8080/SpringMVC_war_exploded/arc`
3. 添加 Controller 类中方法上的路径，添加后为：`http://localhost:8080/SpringMVC_war_exploded/arc/firstController.do`



SpringMVC 根据请求确认返回的资源：

1. 根据 base-url 后的 /arc 先定位到走 FirstController 这个类
2. 根据 /arc 后的 /firstController.do 定位到 firstController() 这个方法
3. 返回的绝对路径为 springmvc.xml 中的视图解析器配置的 prefix 的值 + firstController() 方法的返回值 + 视图解析器配置的 suffix 的值，即`/WEB-INF/view/first.jsp`

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260324215855558-1186135823.png)
