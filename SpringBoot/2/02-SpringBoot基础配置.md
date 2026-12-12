# 1. properties 配置文件

- Spring Boot 默认配置文件是 application.properties
- application.properties 文件中只要输入要配置的属性的关键字就可以进行提示

![](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261211213516962-873061439.png)

- Spring Boot 将配置信息集中在一个文件中写，不管是服务器的配置，还是数据库的配置，逃离一个项目十几种配置文件格式的繁琐局面
- properties 格式的文件书写规范是 key=value

```properties
# 应用服务 WEB 访问端口
server.port=80
# 关闭运行日志图表（banner)
spring.main.banner-mode=off
# 设置运行日志的显示级别
logging.level.root=debug
```

关闭运行日志图表后，服务启动日志不再打印：

```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v2.7.6)
```

> 配置官网：https://docs.spring.io/spring-boot/docs/current/reference/html/application-properties.html#application-properties

- 引入了某个 starter，在配置文件中才可以使用关键字来自动提示这个 starter 相关的配置，比如，在 pom 中注释掉 spring-boot-starter-web 之后，在配置文件中写 port 则不会提示 server.port 配置。

所有的 starter 中都会依赖下面这个starter，叫做 spring-boot-starter。这个 starter 是所有的 Spring Boot 的starter 的基础依赖，里面定义了 Spring Boot 相关的基础配置。

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter</artifactId>
    <version>2.7.6</version>
    <scope>compile</scope>
</dependency>
```

# 2. yml 和 yaml

## 2.1 格式说明

YAML 全称：YAML Ain’t Markup Language（YAML 不是标记语言，标记语言有 HTML、XML 等）

yaml 是标准官方扩展名；yml 是广为流行的简写后缀，语法完全一样。

格式：

```yaml
server:
  port: 80
spring:
  main:
    banner-mode: off
logging:
  level:
    root: info
```

配置文件优先级：application.properties  >  application.yml  >  application.yaml

如果同时存在这3个配置文件，其中的配置都会生效，重复的配置按照优先级生效。

yml 文件具有严格的语法格式要求，如下：

- 大小写敏感
- 属性层级关系使用多行描述，每行结尾使用冒号结束
- 使用缩进表示层级关系，同层级左侧对齐，只允许使用空格（不允许使用Tab键）
- 属性值前面添加空格（属性名与属性值之间使用冒号+空格作为分隔）
- `#`号表示注释

下面列出常见的数据书写格式：

```yaml
boolean: TRUE # TRUE、true、True、FALSE、false、False 均可
float1: 3.14
float2: 6.8523015e+5 # 支持科学计数法，e 代表 ×10 的多少次方
dec_int: 255 # 十进制
oct_int: 0o377 # 八进制
hex_int: 0xFF # 十六进制
bin_int: 0b1111 # 二进制
# 支持带下划线的写法
# 下划线只是数字分隔符，美化用，不改变值
# 位置只要在数字之间就行，不能放在最前、最后、0x 和数字中间
bin_int2: 0b1010_0111_0100_1010_1110
hex_with_underline1: 0x0000_00FF
hex_with_underline2: 0x00_00_00_FF
oct_with_underline: 0o03_77
null: ~ # 使用~表示null
string: HelloWorld # 字符串可以直接书写
string2: "Hello World" # 可以使用双引号包裹特殊字符
date: 2018-02-17 # 日期必须使用 yyyy-MM-dd 格式
datetime: 2018-02-17T15:02:31+08:00 # 时间和日期之间使用T连接，最后使用+代表时区
# 数组格式一：使用减号作为数据开始符号，每行书写一个数据，减号与数据间空格分隔
subject:
  - java
  - python
  - go
user:
  info:
    subject:
      - java
      - python
      - go
# 数组格式二
names: [tom, tony]
# 对象数组格式一
users:
  - name: Tom
    age: 4
  - name: Jerry
    age: 5
# 对象数组格式二
users2:
  -
    name: Tom
    age: 4
  -
    name: Jerry
    age: 5
# 对象数组格式三
users3: [{name: Tom, age: 4}, {name: Jerry, age: 5}]
```

## 2.2 Spring 读取 yml 文件中的数据

### 2.2.1 使用@Value配合SpEL读取单个数据

首先在 application.yml 文件中引入额外的配置文件：

```yaml
spring:
  config:
    import:
      - classpath:test.yml
```

测试用 yml 文件 test.yml，放在 resources 目录下，内容如下：

```yaml
file: test.yml
user:
  name: zhangsan
  age: 22
  phone: 17612341234
  hobbies:
    - music
    - movie
    - study
```

YmlController 内容如下：

```java
package com.arc.springboot.controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.Arrays;

@Controller
@RequestMapping("/read-yml")
public class YmlController {

    @Value("${file}")
    private String file;

    @Value("${user.name}")
    private String name;

    @Value("${user.age}")
    private int age;

    @Value("${user.phone}")
    private String phone;

    @Value("${user.hobbies[0]}")
    private String hobbies0;

    @RequestMapping
    @ResponseBody
    public String getUserInfo() {
        System.out.println(file);
        System.out.println(name);
        System.out.println(age);
        System.out.println(phone);
        System.out.println(hobbies0);
        return "getUserInfo";
    }

}
```

控制台输出：

```
test.yml
yangyunhe
22
17612341234
music
```

注意：不能这样写：

```java
@Value("${user.hobbies}")
private String[] hobbies;
```

直接赋值给数组，则 yaml 文件修改为：

```yaml
user:
  name: zhangsan
  age: 22
  phone: 17612341234
  hobbies: music,movie,study
```

### 2.2.2 使用 Environment 对象读取全部配置信息

```java
package com.arc.springboot.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
@RequestMapping("/read-yml2")
public class YmlController2 {

    @Autowired
    private Environment env;

    @RequestMapping
    @ResponseBody
    public String getUserInfo() {
        String value = env.getProperty("file") + " "
                + env.getProperty("user.name")  + " "
                + env.getProperty("user.age")  + " "
                + env.getProperty("user.phone")  + " "
                + env.getProperty("user.hobbies[0]")  + " "
                + env.getProperty("user.hobbies[1]")  + " "
                + env.getProperty("user.hobbies[2]")  + " ";
        System.out.println(value);
        return value;
    }

}
```

控制台输出：

```
test.yml yangyunhe 22 17612341234 music movie study
```

注意：直接打印 `env.getProperty("user.hobbies")` 会输出 null。

### 2.2.3 读取对象数据

Spring Boot 也提供了可以将一组 yaml 对象数据封装一个 Java 对象的操作。

首先定义一个对象，并将该对象纳入 Spring 管控的范围，也就是定义成一个 bean，然后使用注解 @ConfigurationProperties 指定该对象加载哪一组 yaml 中配置的信息。

```java
package com.arc.springboot.config;

import lombok.Data;
import lombok.ToString;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Data
@ToString
@Component
@ConfigurationProperties(prefix = "user")
public class User {

    private String name;
    private Integer age;
    private String phone;
    private String[] hobbies;

}
```

@ConfigurationProperties 注解的作用是指定要加载的数据前缀，这个前缀下的所有属性就会封装到对象中。数据属性名要与对象的变量名一一对应。

```java
package com.arc.springboot.controller;

import com.arc.springboot.config.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
@RequestMapping("/read-yml3")
public class YmlController3 {

    @Autowired
    private User user;

    @RequestMapping
    @ResponseBody
    public String getUserInfo() {
        System.out.println(user);
        return user.toString();
    }

}
```

输出：

```
User(name=yangyunhe, age=22, phone=17612341234, hobbies=[music, movie, study])
```

### 2.2.4 yaml 文件中的数据引用

在书写 yaml 数据时，经常出现如下现象，比如很多个文件都具有相同的目录前缀:

```yaml
center:
	dataDir: /usr/local/fire/data
    tmpDir: /usr/local/fire/tmp
    logDir: /usr/local/fire/log
    msgDir: /usr/local/fire/msgDir
```

可以使用引用格式来定义数据，就是搞个变量名，然后引用变量，格式如下：

```yaml
baseDir: /usr/local/fire
center:
    dataDir: ${baseDir}/data
    tmpDir: ${baseDir}/tmp
    logDir: ${baseDir}/log
    msgDir: ${baseDir}/msgDir
```

如果需要使用转义字符，需要将数据字符串使用双引号包裹起来：

```yaml
lesson: "Spring\tboot\nlesson"
```

