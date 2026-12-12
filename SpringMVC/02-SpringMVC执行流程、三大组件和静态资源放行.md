# 1. SpringMVC 执行流程

1. Tomcat 启动：加载应用的 web.xml
2. 实例化并初始化 Servlet
3. 加载 springmvc.xml 配置文件，创建 Spring 容器，根据配置初始化容器中的对象
4. 客户端发送请求：hello
5. 请求到达前端控制器（DispatcherServlet）
6. 前端控制器截取请求的动作名称 hello，并从 @RequestMapping 中找
7. 找到后，执行控制器中的方法
8. 方法有返回值，根据返回值通过 InternalResourceViewResolver 找到响应的结果
9. 响应浏览器，展示结果

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260324220405370-1970158755.png)

1. DispatcherServlet：前端控制器 

用户请求到达前端控制器，它就相当于 mvc 模式中的 c，dispatcherServlet 是整个流程控制的中心，由它调用其它组件处理用户的请求，dispatcherServlet 的存在降低了组件之间的耦合性。 

2. HandlerMapping：处理器映射器 

HandlerMapping 负责根据用户请求找到 Handler 即处理器，SpringMVC 提供了不同的映射器实现不同的映射方式，例如：配置文件方式，实现接口方式，注解方式等。 

3. Handler：处理器 （自己定义的 Controller 处理单元）

它就是我们开发中要编写的具体业务控制器。由 DispatcherServlet 把用户请求转发到 Handler。由 Handler 对具体的用户请求进行处理。 

4. HandlAdapter：处理器适配器 

通过 HandlerAdapter 对处理器进行执行，这是适配器模式的应用，通过扩展适配器可以对更多类型的处理器进行执行。

5. View Resolver：视图解析器 

View Resolver 负责将处理结果生成 View 视图，View Resolver 首先根据逻辑视图名解析成物理视图名，即具体的页面地址，再生成 View 视图对象，最后对 View 进行渲染将处理结果通过页面展示给用户。 

6. View：视图

SpringMVC 框架提供了很多的 View 视图类型的支持，包括：jstlView、freemarkerView、pdfView 等。我们最常用的视图就是 jsp。 一般情况下需要通过页面标签或页面模版技术将模型数据通过页面展示给用户，需要由程序员根据业务需求开发具体的页面。 



# 2. 三大组件

在 SpringMVC 的各个组件中，处理器映射器（HandlerMapping）、处理器适配器（HandlAdapter）、视图解析器（View Resolver）称为 SpringMVC 的三大组件。应该在 springmvc 配置文件中配置这三个组件。

HandlerMapping 的实现类的作用 ：实现类 RequestMappingHandlerMapping，它会处理 @RequestMapping 注解，并将其注册到请求映射表中。 

HandlerAdapter 的实现类的作用：实现类 RequestMappingHandlerAdapter，则是处理请求的适配器，确定调用哪个类的哪个方法，并且构造方法参数，返回值。

使 用 `<mvc:annotation-driven>` 自动加载 RequestMappingHandlerMapping（处理映射器）和 RequestMappingHandlerAdapter（处 理 适 配 器）， 可在 springmvc.xml 配置文件中使用 `<mvc:annotation-driven>`替代注解处理器和适配器的配置。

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
       xmlns:mvc="http://www.springframework.org/schema/mvc"
       xmlns:tool="http://www.springframework.org/schema/tool"
       xsi:schemaLocation="http://www.springframework.org/schema/beans
       http://www.springframework.org/schema/beans/spring-beans.xsd
       http://www.springframework.org/schema/util
       http://www.springframework.org/schema/util/spring-util.xsd
       http://www.springframework.org/schema/context
       http://www.springframework.org/schema/context/spring-context.xsd
       http://www.springframework.org/schema/tx
       http://www.springframework.org/schema/tx/spring-tx.xsd
       http://www.springframework.org/schema/aop
       http://www.springframework.org/schema/aop/spring-aop.xsd
       http://www.springframework.org/schema/mvc
       http://www.springframework.org/schema/mvc/spring-mvc.xsd
       http://www.springframework.org/schema/tool
       http://www.springframework.org/schema/tool/spring-tool.xsd">

    <!-- 扫描的包 -->
    <context:component-scan base-package="com.arc"/>

    <!-- 配置视图解析器 -->
    <bean class="org.springframework.web.servlet.view.InternalResourceViewResolver">
        <property name="prefix" value="/WEB-INF/view"/>
        <property name="suffix" value=".jsp"/>
    </bean>

    <!-- 手动配置处理器映射器 -->
    <!-- <bean class="org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerMapping"/> -->
    <!-- 手动配置处理器适配器 -->
    <!-- <bean class="org.springframework.web.servlet.mvc.method.annotation.RequestMappingHandlerAdapter"/> -->
    <!-- 上面两行配置由一行配置代替，会自动注册 RequestMappingHandlerMapping 与 RequestMappingHandlerAdapter 两个 Bean -->
    <mvc:annotation-driven/>

</beans>
```

注意：在 xml 配置文件中新增了对命名空间 mvc 的引入：

- `xmlns:mvc="http://www.springframework.org/schema/mvc"`
- `http://www.springframework.org/schema/mvc`
- `http://www.springframework.org/schema/mvc/spring-mvc.xsd`

当配置了`mvc:annotation-driven`后，Spring 就知道了用户启用了注解驱动。然后 Spring 通过 `context:component-scan`标签的配置，会自动将扫描到的 @Component，@Controller，@Service，@Repository 等注解标记的组件注册到工厂中，来处理用户的请求，这个时候就具备接收返回的 json 数据、参数验证、统一异常等功能了。

# 3. 静态资源放行

通常在访问的 jsp 中，一定会引入静态资源，比如：

```jsp
<link rel="stylesheet" type="text/css" href="css/xxx.css">
<script src="js/xxx.js"></script>
<img src="img/xxx.png"/>
```

由于在 web.xml 中配置了：

```xml
<servlet-mapping>
    <servlet-name>dispatcherServlet</servlet-name>
    <url-pattern>/</url-pattern>
</servlet-mapping>
```

即，除了直接访问 jsp 之外，其他的请求都要经过 DispatcherServlet。

那么在访问到 jsp 后，再访问其引入的静态资源，会经过 DispatcherServlet，DispatcherServlet 将请求交由 HandlerMapping 处理，由于对静态资源的访问路径肯定不会存在 Controller 层的 @RequestMapping 注解中，所以 DispatcherServlet 会返回 404。

解决办法就是在 springmvc.xml 配置文件中对静态资源进行放行：

```xml
<!-- 静态资源放行
    mapping：请求的 url 中的路径
    location：对应的路径对应的项目中的实际目录
    静态资源通常有 js、css、img 等，如果还有其他类型，则要继续增加放行的配置
    更推荐的做法是把所有的静态资源统一放在 static 目录下，static 目录下再分为 js、css、img 等
-->
<!--
<mvc:resources mapping="/js/**" location="/js/"/>
<mvc:resources mapping="/img/**" location="/img/"/>
<mvc:resources mapping="/css/**" location="/css/"/>
-->
<mvc:resources mapping="/static/**" location="/static/"/>
```

静态资源统一存储在 static 目录下，目录结构为：

```
src
	main
		webapp
			static
				css
				img
				js
			WEB-INF
			index.jsp
```

index.jsp 对静态资源的引入要替换路径：

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Home</title>
    <link rel="stylesheet" type="text/css" href="static/css/xxx.css">
    <script src="static/js/xxx.js"></script>
</head>
<body>
    This is index page!
    <img src="static/img/xxx.png"/>
</body>
</html>
```
