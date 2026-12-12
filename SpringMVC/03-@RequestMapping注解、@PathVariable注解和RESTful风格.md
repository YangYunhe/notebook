# 1. @RequestMapping

## 1.1 控制请求方式

@RequestMapping 注解控制请求方式的属性：

- 默认属性 value 或者 path，代表请求路径
- method 属性可以控制请求的方式，值为 RequestMethod 的枚举值

Controller 层代码新增：

```java
/**
 * 如果只设置 value 一个属性，那么 'value =' 这部分可以不写
 * value 的别名是 path，path 的别名是 value
 * value = {"/myController.do", "myController.action"} 等同于 path = {"/myController.do", "myController.action"}
 * 等同于 {"/myController.do", "myController.action"}
 * value 中的路径一个带了 '/'，一个没有，都可以
 */
@RequestMapping(value = {"/myController.do", "myController.action"})
public String myController() {
    return "first";
}

/**
 * 支持多个请求方式，可以在大括号中用英文逗号分隔来配置多个
 * method = {RequestMethod.POST, RequestMethod.GET}
 */
@RequestMapping(path = "/myController2.do", method = RequestMethod.POST)
public String myController2() {
    return "first";
}
```



在 index.jsp 中新增表单：

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Home</title>
    <link rel="stylesheet" type="text/css" href="static/css/xxx.css">
    <script src="static/js/xxx.js"></script>
</head>
<body>
    This is index page!<br>
    <img src="static/images/cat.webp"/><br>

    <form action="arc/myController2.do" method="get">
        <input type="submit" value="提交">
    </form>
    <br>

</body>
</html>
```

点击页面上的“提交”按钮后，由于方法限制请求只能使用 POST 请求方式，而表单使用 GET 方式提交，所以会报错。

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260325210320800-258637611.png)

而如果表单使用 POST 方式提价，则可以跳转到 first.jsp。

## 2.2 控制请求方式和请求头

@RequestMapping 注解控制请求参数和请求头的属性：

- params 属性控制请求携带的参数
  - `params = {"key1"}`：请求中必须包含名为 key1 的参数
  - `params = {"!key1"}`：请求中不能包含名为 key1 的参数
  - `params = {"username=root"}`：请求中必须包含名为 username 的参数，且值必须是 root
  - `params = {"username!=root"}`：请求中必须包含名为 username 的参数，但是值不能是 root
  - 多个参数使用英文逗号分隔：`params = {"key1", "!key2", "key3=value3", "key4!=value4"}`
- headers 属性控制请求头中的内容，语法与 params 一样



Controller 层代码新增：

```java
@RequestMapping(path = "/testRequestParams", params = {"username!=root", "password"})
public String testRequestParams() {
    return "first";
}
```

要求参数中比如携带 username 和 password，但是 username 的值不能等于 root。



在 index.jsp 中新增表单：

```jsp
<form action="arc/testRequestParams">
    <input type="text" name="username">
    <input type="text" name="password">
    <input type="submit" value="测试参数控制">
</form>
<br>
```



只要表单中提交的参数不满足方法的配置，就会报错：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260325212626560-1152102566.png)

Controller 层代码新增：

```java
@RequestMapping(path = "/testRequestHeaders", headers = "accept-encoding=gzip, deflate, br")
public String testRequestHeaders() {
    return "first";
}
```

要求请求头的中的 accept-encoding 的值必须为 gzip, deflate, br。



在 index.jsp 中新增表单：

```jsp
<form action="arc/testRequestHeaders">
    <input type="submit" value="测试请求头控制">
</form>
<br>
```



我的浏览器默认的 accept-encoding 的值为 gzip, deflate, br, zstd。不满足方法要求，所以点击“测试请求头控制”按钮后，报错：

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260325213749854-17228080.png)



# 2. @PathVariable 注解和 RESTful 风格

## 2.1 RESTful 风格介绍

REST 是一种软件架构风格。

REST 即表述性状态传递（英文：Representational State Transfer，简称 REST）是 Roy Fielding 博士在 2000 年他的博士论文中提出来的一种软件架构风格。它是一种针对网络应用的设计和开发方式，可以降低开发的复杂性，提高系统的可伸缩性。

在三种主流的 Web 服务实现方案中，因为 REST 模式的 Web 服务与复杂的 SOAP 和 XML-RPC 对比来讲明显的更加简洁，越来越多的 web 服务开始采用 REST 风格设计和实现。例如，Amazon.com 提供接近 REST 风格的 web 服务进行图书查找；雅虎提供的 Web 服务也是 REST 风格的。

表述性状态转移是一组架构约束条件和原则。满足这些约束条件和原则的应用程序或设计就是 RESTful。需要注意的是 REST 是设计风格而不是标准。REST 通常基于使用 HTTP，URI，和 XML（标准通用标记语言下的一个子集）以及 HTML（标准通用标记语言下的一个应用）这些现有的广泛流行的协议和标准。

REST 定义了一组体系架构原则，您可以根据这些原则设计以系统资源为中心的 Web 服务，包括使用不同语言编写的客户端如何通过 HTTP 处理和传输资源状态。如何考虑使用它的 Web 服务的数量，REST 近年来已经成为最主要的 Web 服务设计模式。事实上，REST 对 Web 的影响非常大，由于其使用相当方便，已经普遍地取代了基于 SOAP 和 WSDL 的接口设计。

REST 这个概念于 2000 年由 Roy Fielding（HTTP 规范的主要编写者之一）在就读加州大学欧文分校期间在学术论文 “Architectural Styles and the Design of Network-based Software Architectures”首次提出。论文中对使用 Web 服务作为分布式计算平台的一系列软件体系结构原则进行了分析，其中提出的 REST 概念并没有获得太多关注。今天，REST 的主要框架已经开始出现，但仍然在开发中。

普通形式的 URL：

- `*****/contextPath/aaa.do`
- `*****/contextPath/aaa.jsp` 
- `*****/contextPath/aaa.html`
- `*****/contextPath/css/aaa.css` 
- `*****/contextPath/js/aaa.js` 
- `*****/contextPath/aaa.do?id=10&username=root`

RESTful 风格的 URL：

- `*****/contextPath/aaa/10/root`
- `*****/contextPath/aaa`

## 2.2 @PathVariable 注解测试

Controller 层代码新增：

```java
/**
 * /testPathVariable/{id}/{username}
 * @PathVariable("id") 和 @PathVariable("username") 中的值与路径中定义的两个值要一样
 * Integer id、String username 这两个参数名不需要命名为 id 和 username，但建议保持一致，见名知义
 * 路径中的任何值都会被当成字符串处理，这里写了 Integer id，只要可以转换，那么会自动转换
 */
@RequestMapping("/testPathVariable/{id}/{username}")
public String testPathVariable(@PathVariable("id") Integer id, @PathVariable("username") String username) {
    System.out.println("id=" + id);
    System.out.println("username=" + username);
    return "first";
}
```

浏览器访问：`http://localhost:8080/SpringMVC_war_exploded/arc/testPathVariable/10/root`

控制台打印：

```
id=10
username=root
```

## 2.3 REST 测试

Http 协议中，四个表示操作方式的动词“GET、POST、PUT、DELETE”，他们对应四种基本操作，GET 用来获取资源，POST 用来新建资源，PUT 用来更新资源，DELETE 用来删除资源 。

简单的说，就是我们在访问资源时，可以通过这四个状态来表示对于资源的不同操作，这四个状态表现为我们请求的四种方式。

- /controller/1  HTTP GET：得到 id 为 1 的资源 
- /controller/1  HTTP DELETE：删除 id 为 1 的资源 
- /controller/1  HTTP PUT：更新 id 为 1 的资源 
- /controller/1  HTTP POST：增加 id 为 1 的资源

在访问同一个 url 的时候，通过不同的请求方式，对应到不同的 controller 处理单元。

在 web.xml 中配置 hiddenHttpMethodFilter：

```xml
<filter>
    <filter-name>hiddenHttpMethodFilter</filter-name>
    <filter-class>org.springframework.web.filter.HiddenHttpMethodFilter</filter-class>
</filter>
<filter-mapping>
    <filter-name>hiddenHttpMethodFilter</filter-name>
    <url-pattern>/*</url-pattern>
</filter-mapping>
```

新增 Controller 类：

```java
package com.arc.controller;

import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/myRestController")
public class MyRestController {

    @RequestMapping(value = "/testRest/{id}", method = RequestMethod.PUT)
    public String testPut(@PathVariable("id") Integer id) {
        System.out.println("testPut, id=" + id);
        return "show";
    }

    @RequestMapping(value = "/testRest/{id}", method = RequestMethod.DELETE)
    public String testDelete(@PathVariable("id") Integer id) {
        System.out.println("testDelete, id=" + id);
        return "show";
    }

    @RequestMapping(value = "/testRest/{id}", method = RequestMethod.POST)
    public String testPost(@PathVariable("id") Integer id) {
        System.out.println("testPost, id=" + id);
        return "show";
    }

    @RequestMapping(value = "/testRest/{id}", method = RequestMethod.GET)
    public String testGet(@PathVariable("id") Integer id) {
        System.out.println("testGet, id=" + id);
        return "show";
    }

}
```

说明：

- 类上的注释 @RestController：方法 return 的 "show" 是显示在页面上的内容
- 类上的注释 @Controller：方法 return 的字符串是跳转路径中的一部分

新增页面 rest.jsp：

```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>rest</title>
</head>
<body>

This is rest page!<br>

<form action="myRestController/testRest/10" method="POST">
    <!-- 请求中携带一个特殊的参数 _method 用该参数表示 PUT 和 DELETE 请求 -->
    <input type="hidden" name="_method" value="PUT">
    <input type="submit" value="PUT">
</form>
<br>

<form action="myRestController/testRest/10" method="POST">
    <input type="hidden" name="_method" value="DELETE">
    <input type="submit" value="DELETE">
</form>
<br>

<form action="myRestController/testRest/10" method="POST">
    <input type="submit" value="POST">
</form>
<br>

<form action="myRestController/testRest/10" method="GET">
    <input type="submit" value="GET">
</form>
<br>

</body>
</html>
```

访问`http://localhost:8080/SpringMVC_war_exploded/rest.jsp`，页面显示 4 个按钮。

点击`PUT`，控制台输出`testPut, id=10`；
点击`GET`，控制台输出`testGet, id=10`；
点击`DELETE`，控制台输出`testDelete, id=10`；
点击`POST`，控制台输出`testPost, id=10`。

## 2.4 HiddenHttpMethodFilter 原理

```java
@Override
protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
        throws ServletException, IOException {

    HttpServletRequest requestToUse = request;
    // 如果 method = POST
    if ("POST".equals(request.getMethod()) && request.getAttribute(WebUtils.ERROR_EXCEPTION_ATTRIBUTE) == null) {
        // 获取 paramValue 即表单中 _method 的值 
        String paramValue = request.getParameter(this.methodParam);
        if (StringUtils.hasLength(paramValue)) {
            String method = paramValue.toUpperCase(Locale.ENGLISH);
            if (ALLOWED_METHODS.contains(method)) {
                // 根据表单中 _method 的值进行转发
                requestToUse = new HttpMethodRequestWrapper(request, method);
            }
        }
    }

    filterChain.doFilter(requestToUse, response);
}
```

![image](https://img2024.cnblogs.com/blog/3706506/202603/3706506-20260325224516090-1482717959.png)
