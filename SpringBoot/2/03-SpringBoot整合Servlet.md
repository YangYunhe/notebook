# 1. 开发步骤

## 1.1 pom.xml

```xml
<dependency>
	<groupId>org.springframework.boot</groupId>
	<artifactId>spring-boot-starter-web</artifactId>
</dependency>
```

## 1.2 application.yml

```yaml
server:
  port: 80
```

## 1.3 Servlet

```java
package com.arc.springboot.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "myServlet", urlPatterns = "/srv")
public class MyServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("Hello SpringBoot Servlet");
        super.doGet(req, resp);
    }

}
```

## 1.4 启动类

修改启动类，注册 Servlet

```java
package com.arc.springboot;

import com.arc.springboot.servlet.MyServlet;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;
import org.springframework.boot.web.servlet.ServletRegistrationBean;

@SpringBootApplication
@ServletComponentScan
public class Application {

    public static void main(String[] args) {
        SpringApplication.run(Application.class, args);
    }

    public ServletRegistrationBean<MyServlet> getServletRegistrationBean() {
        ServletRegistrationBean<MyServlet> servletBean = new ServletRegistrationBean<>(new MyServlet(), "/s2");
        servletBean.setLoadOnStartup(1);
        return servletBean;
    }

}
```

这里同时展示了两种注册 Servlet 的方式：

- `@ServletComponentScan` + `@WebServlet`：扫描 `MyServlet` 上注解，注册 `/srv``
- `ServletRegistrationBean`：Java 代码方式手动注册同一个 `MyServlet`，映射 `/s2`，设置启动加载优先级

实测，手动注册的 Servlet 的访问路径 /s2 生效（访问后页面虽然报错，但是控制台打印了 Hello SpringBoot Servlet），MyServlet 的注解中的访问路径 /srv 无法访问。

## 1.5 Filter

```java
package com.arc.springboot.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import java.io.IOException;

@WebFilter(filterName = "MyFilter", urlPatterns = "/filter")
public class MyFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        System.out.println("init");
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        System.out.println("filter");
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        System.out.println("destroy");
    }
}
```

加入 Filter 后，重启服务，控制台打印：

```
init
```

访问：http://localhost/filter，控制台打印：

```
filter
```

urlPatterns = "/filter" 修改为 urlPatterns = "/*" 则所有请求都会过这个 Filter。

同样，使用 FilterRegistrationBean 可以手动注册 Filter。



## 1.6 Listener

Listener 是 Servlet 规范定义的一种特殊类，用于监听 ServletContext、HttpSession 和 ServletRequest 等域对象的创建和销毁事件。监听域对象的属性发生修改的事件，用于在事件发生前、发生后做一些必要的处理。可用于以下方面：

1、统计在线人数和在线用户
2、系统启动时加载初始化信息
3、统计网站访问量
4、记录用户访问路径

```java
package com.arc.springboot.filter;

import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

public class MyHttpSessionListener implements HttpSessionListener {

    public static int online = 0;

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        System.out.println("创建 Session");
        online++;
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        System.out.println("销毁 Session");
    }
}
```

在启动类中添加手动注册 Listener 的代码：

```java
@Bean
public ServletListenerRegistrationBean<MyHttpSessionListener> registerListener() {
    ServletListenerRegistrationBean listenerBean = new ServletListenerRegistrationBean();
    listenerBean.setListener(new MyHttpSessionListener());
    System.out.println("listener");
    return listenerBean;
}
```

## 1.7 Controller

添加一个 Controller 触发监听器。

```java
package com.arc.springboot.controller;

import com.arc.springboot.filter.MyHttpSessionListener;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

@RestController
public class MyController {

    @RequestMapping("login")
    public String login(HttpServletRequest request) {
        // 创建 HttpSession，true：自动创建
        HttpSession session = request.getSession(true);
        return "login";
    }

    @RequestMapping("online")
    public String online() {
        return "当前在线人数：" + MyHttpSessionListener.online;
    }

}
```

效果：

- 访问 http://localhost/online 当前在线人数：0
- 访问 http://localhost/login 后再访问 online，当前在线人数：1



# 2. Spring 项目结构

```
demo-springboot/
├── pom.xml                                            # Maven 依赖、插件
├── README.md
├── mvnw / mvnw.cmd                                    # maven wrapper（可选）
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── arc
│   │   │           └── demo
│   │   │               ├── DemoApplication.java        # 启动类
│   │   │               ├── config                      # 配置类、Bean、WebMvcConfig
│   │   │               ├── controller
│   │   │               ├── service
│   │   │               ├── repository / mapper
│   │   │               ├── servlet                     # 原生 Servlet、Filter、Listener
│   │   │               └── common                      # 工具、常量、全局异常
│   │   ├── resources                                   # Spring Boot 默认资源目录（优先推荐）
│   │   │   ├── application.yml
│   │   │   ├── application-dev.yml
│   │   │   ├── application-prod.yml
│   │   │   ├── static                                # 静态资源
│   │   │   │   ├── css
│   │   │   │   ├── js
│   │   │   │   ├── images
│   │   │   │   └── index.html
│   │   │   ├── public                                # 备选静态路径
│   │   │   ├── resources                             # 备选静态路径
│   │   │   ├── META-INF
│   │   │   │   └── resources                         # 备选静态路径
│   │   │   ├── templates                             # 模板引擎（Thymeleaf 等，不能直接访问）
│   │   │   ├── banner.txt
│   │   │   └── data.sql / schema.sql
│   │   └── webapp                                    # 【可选】传统 web 根目录
│   │       ├── index.html                            # 传统 web 根资源
│   │       └── WEB-INF
│   │           ├── web.xml                           # 可选，老 Servlet 部署描述符
│   │           ├── jsp                               # JSP 放这里，只能服务端转发，不能直接访问
│   │           ├── classes                           # 传统 WAR 编译 class（SpringBoot 一般不用）
│   │           └── lib                               # 传统 WAR 附加依赖（SpringBoot 一般不用）
│   └── test
│       ├── java
│       │   └── com/arc/demo
│       └── resources                                  # 测试专用配置、测试数据
└── target                                             # 编译输出、打包产物
```

