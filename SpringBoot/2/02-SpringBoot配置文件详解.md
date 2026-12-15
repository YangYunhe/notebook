SpringBoot 默认读取项目下名字为 application 开头的 yml、yaml、properties 这三种格式的配置文件：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261213135225916-1179349915.png)



# 1. properties 配置文件

## 1.1 properties 配置文件说明

application.properties 文件中只要输入要配置的属性的关键字就可以进行提示

![](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261211213516962-873061439.png)

- Spring Boot 将配置信息集中在一个文件中写，不管是服务器的配置，还是数据库的配置，逃离一个项目十几种配置文件格式的繁琐局面
- properties 格式的文件书写规范是 key=value
- 每一个`.`都代表一个层级

```properties
# 应用服务 WEB 访问端口
server.port=80
# 关闭运行日志图表（banner)
spring.main.banner-mode=off
# 设置运行日志的显示级别
logging.level.root=debug
# 应用上下文路径
# 作用：给整个 Spring Boot Web 应用加一层统一前缀，默认是 /
# 现在所有的请求需要访问 http://localhost/springboot/xxx
server.servlet.context-path=/springboot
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

## 1.2 使用@Value配合SpEL读取单个数据

测试 SpringBoot 读取 application.properties 中的配置，在 application.properties 添加如下配置：

```properties
person.name=zhangsan
person.age=12
person.gender=男
person.desc=my name is ${person.name},my age is ${person.age}
my.secret=${random.value}
my.number=${random.int}
my.bignumber=${random.long}
my.uuid=${random.uuid}
# 生成一个 [0,10) 之间的随机整数。
# ${random.int[10]} 这样写也可以
my.number.less.than.ten=${random.int(10)}
# 生成一个 [1024,65536) 之间的随机整数。
# ${random.int(1024,65536)} 这样写也可以
my.number.in.range=${random.int[1024,65536]}
```

添加实体类：

```java
package com.arc.springboot.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@AllArgsConstructor
@NoArgsConstructor
@ToString
@Data
@Component
public class Person {

    @Value("${person.name}")
    private String name;
    @Value("${person.age}")
    private int age;
    @Value("${person.gender}")
    private String gender;
    @Value("${person.desc}")
    private String desc;

    @Value("${my.secret}")
    private String secret;
    @Value("${my.number}")
    private int randomInt1;
    @Value("${my.bignumber}")
    private long randomLong;
    @Value("${my.uuid}")
    private String uuid;
    @Value("${my.number.less.than.ten}")
    private int randomInt2;
    @Value("${my.number.in.range}")
    private int randomInt3;

}
```

测试类：

```java
package com.arc.springboot;

import com.arc.springboot.config.Person;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class PropertiesTests {

    @Autowired
    Person person;

    @Test
    void readProperties() {
        System.out.println(person);
    }

}
```

输出：

```
Person(name=zhangsan, age=12, gender=男, desc=my name is zhangsan,my age is 12, secret=af54b8287fc1073ca165afc350fd5c84, randomInt1=1390029381, randomLong=741806074082570435, uuid=9ec712a9-a815-4ebd-9ccc-6e08275cafce, randomInt2=9, randomInt3=4029)
```

## 1.3 多环境配置

在实际开发中，一套代码可能会被同时部署到开发、测试、生产等多个服务器中，每个环境中诸如数据库密码等这些个性化配置是避免不了的，虽然可以通过自动化运维部署的方式使用外部参数在服务启动时临时替换属性值，但这也意味着运维成本增高。

在 resources 目录下创建多个配置文件：

- application-dev.properties

- application-test.properties

- application-prod.properties

在 application.properties 中设置激活哪套环境的配置：

```properties
spring.profiles.active=dev/test/prod
```

激活 profile 之后，`application-{profile}.properties` 的同名 key 会覆盖 `application.properties` 的值。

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
- 使用缩进表示层级关系，同层级左侧对齐，只允许使用空格（不允许使用Tab键），缩进长度没有限制，只要元素对齐就表示这些元素属于一个层级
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
  desc: my name is ${user.name}, I am ${user.age} years old
#  hobbies: [music,movie,study]
#  hobbies: music,movie,study
  hobbies:
    - music
    - movie
    - study
```

测试类内容如下：

```java
package com.arc.springboot;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.Arrays;

@SpringBootTest
public class YamlTests {

    @Value("${file}")
    private String file;

    @Value("${user.name}")
    private String name;

    @Value("${user.age}")
    private int age;

    @Value("${user.phone}")
    private String phone;

    @Value("${user.desc}")
    private String desc;

    @Value("${user.hobbies}")
    private String[] hobbies;

    @Value("${user.hobbies[0]}")
    private String hobbies0;

    @Test
    public void getUserInfo() {
        System.out.println(file);
        System.out.println(name);
        System.out.println(age);
        System.out.println(phone);
        System.out.println(desc);
        System.out.println(Arrays.toString(hobbies));
        System.out.println(hobbies0);
    }

}
```

注意，yml 中写：

```yaml
hobbies:
  - music
  - movie
  - study
```

或者：

```yaml
hobbies: [music,movie,study]
```

直接给 Stirng[] 赋值：

```java
@Value("${user.hobbies}")
private String[] hobbies;
```

则报错：

```
Caused by: java.lang.IllegalArgumentException: Could not resolve placeholder 'user.hobbies' in value "${user.hobbies}"
```

使用这两种写法后，`${user.hobbies[0]}` 这样的写法可以被正确解析。

yml 中写：

```yaml
hobbies: music,movie,study
```

那么：`${user.hobbies}` 给 String[] 赋值，可以通过，但 `${user.hobbies[0]}` 这样的写法就无法被正确解析。



### 2.2.2 使用 Environment 对象读取全部配置信息

```java
package com.arc.springboot;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.core.env.Environment;

@SpringBootTest
public class YamlTests2 {

    @Autowired
    private Environment env;

    @Test
    public void getUserInfo2() {
        String value = env.getProperty("file") + " "
                + env.getProperty("user.name")  + " "
                + env.getProperty("user.age")  + " "
                + env.getProperty("user.phone")  + " "
                + env.getProperty("user.desc")  + " "
                + env.getProperty("user.hobbies")  + " "
                + env.getProperty("user.hobbies[0]")  + " "
                + env.getProperty("user.hobbies[1]")  + " "
                + env.getProperty("user.hobbies[2]")  + " ";
        System.out.println(value);
    }

}
```

注意，yml 中写：

```yaml
hobbies:
  - music
  - movie
  - study
```

或者：

```yaml
hobbies: [music,movie,study]
```

输出：

```java
test.yml yangyunhe 22 17612341234 my name is yangyunhe, I am 22 years old null music movie study
```

yml 中写：

```yaml
hobbies: music,movie,study
```

输出：

```
test.yml yangyunhe 22 17612341234 my name is yangyunhe, I am 22 years old music,movie,study null null null
```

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
    private String desc;
    private String[] hobbies;

}
```

@ConfigurationProperties 注解的作用是指定要加载的数据前缀，这个前缀下的所有属性就会封装到对象中。数据属性名要与对象的变量名一一对应。

```java
package com.arc.springboot;

import com.arc.springboot.config.User;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
public class YamlTests3 {

    @Autowired
    private User user;

    @Test
    public void getUserInfo3() {
        System.out.println(user);
    }

}
```

输出：

```
User(name=yangyunhe, age=22, phone=17612341234, desc=my name is yangyunhe, I am 22 years old, hobbies=[music, movie, study])
```

### 2.2.4 @ConfigurationProperties 与 @Value 对比

| 功能       | @ConfigurationProperties | @Value |
| ---------- | ------------------------ | ------ |
| 松散绑定   | 是                       | 否     |
| 元数据支持 | 是                       | 否     |
| SpEL表达式 | 否                       | 是     |

松散绑定（Relaxed Binding）是 Spring Boot 的特性：配置文件里 key 的写法，可以不用和 Java 实体字段名严格一模一样，也能自动绑定上。

Java 类字段：

```java
private String userName;
```

下面这些写法，用 `@ConfigurationProperties` 都能绑定到 `userName`：

```
userName=张三
user-name=张三
user_name=张三
USER_NAME=张三
```

对应的 YAML 同样生效：

```
userName: 张三
user-name: 张三
user_name: 张三
USER_NAME: 张三
```

规则简要

- 驼峰 userName：标准写法
- 短横线 kebab-case：user-name（yml 推荐、可读性好）
- 下划线 snake_case：user_name
- 全大写带下划线：USER_NAME（适合环境变量）

元数据，特指 Spring Boot 配置元数据（configuration metadata）。是配置项的描述信息，让 IDE 知道这个配置 key 叫什么、类型是什么、作用、有没有默认值，从而实现自动提示、文档、跳转。

配合依赖：

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-configuration-processor</artifactId>
    <optional>true</optional>
</dependency>
```

当用 `@ConfigurationProperties` 定义配置类，编译的时候这个处理器会自动生成：

```
META-INF/spring-configuration-metadata.json
```

这个 json 就是配置元数据。里面每条记录包含：

- 配置 key 名称
- 值类型（String、int、List 等）
- 描述注释
- 默认值
- 是否废弃

在 application.yml/properties 写配置的时候：

- 输入前缀，IDE 弹出候选提示
- 悬浮上去看注释说明
- 非法值、类型不匹配给出提示

SpEL = Spring Expression Language，Spring 表达式语言。是 Spring 自己的一套表达式语法，用来在运行时动态求值。

比如：

```java
// 1. 属性占位：读取配置
@Value("${user.name}")
private String name;

// 2. SpEL：#{} 里面可以写逻辑
@Value("#{ 1 + 2 }")
private Integer sum;

@Value("#{ T(java.lang.Math).random() * 100 }")
private Double randomNum;

@Value("#{ 'hello'.toUpperCase() }")
private String upperStr;

// 引用容器里的 Bean
@Value("#{someBean.someMethod()}")
private String val;
```

### 2.2.5 yaml 文件中的数据引用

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

## 2.3 多环境

```yaml
spring:
  profiles:
    active: test
---
spring:
  profiles: dev
server:
  port: 8080
---
spring:
  profiles: test
server:
  port: 8081
```

# 3. 配置文件存放位置

① 当前项目根目录中

![image](https://img2024.cnblogs.com/blog/3706506/202604/3706506-20260404201853944-1081141660.png)

② 当前项目根目录下的一个/config子目录中

![image](https://img2024.cnblogs.com/blog/3706506/202604/3706506-20260404201931696-1849128216.png)

③ 项目的 resources 即 classpath 根路径中

![image](https://img2024.cnblogs.com/blog/3706506/202604/3706506-20260404202000903-1382259336.png)

④ 项目的 resources 即 classpath 根路径下的 /config 目录中

![image](https://img2024.cnblogs.com/blog/3706506/202604/3706506-20260404202032220-626584668.png)

优先级：

② > ① > ④ > ③
