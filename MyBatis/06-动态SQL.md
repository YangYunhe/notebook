在实际场景中经常遇到很多按照很多查询条件进行查询的情况，比如根据不同的条件筛选商品。其中经常出现很多条件不取值的情况，在后台应该如何完成最终的 SQL 语句呢？

 如果采用 JDBC 进行处理，需要根据条件是否取值进行 SQL 语句的拼接，一般情况下是使用 StringBuilder 类及其 append 方法实现，还是有些繁琐的。如果你有使用 JDBC 或其它类似框架的经验，你就能体会到根据不同条件拼接 SQL 语句的痛苦。例如拼接时要确保不能忘记添加必要的空格，还要注意去掉列表最后一个列名的逗号。利用动态 SQL 这一特性可以彻底摆脱这种痛苦。

MyBatis 的动态 SQL 功能，将使用 Java 代码拼接 SQL 语句，改变为在 XML 映射文件中截止标签拼接 SQL 语句。相比而言，大大减少了代码量，更灵活、高度可配置、利于后期维护。

MyBatis 中动态 SQL 是编写在 mapper.xml 中的，其语法和 JSTL 类似，但是却是基于强大的 OGNL 表达式实现的。

MyBatis 也可以在注解中配置 SQL，但是由于注解功能受限，尤其是对于复杂的 SQL 语句，可读性很差，所以较少使用。

# 1. if 标签

接口：

```java
package com.arc.mybatis.mapper;

import com.arc.mybatis.pojo.Emp;

import java.util.List;

public interface EmpMapper5 {

    List<Emp> findByCondition(Emp emp);

}
```

mapper 文件：

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
        PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
        "http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<mapper namespace="com.arc.mybatis.mapper.EmpMapper5">

    <!-- List<Emp> findByCondition(Emp emp); -->
    <select id="findByCondition" resultType="emp">
        select * from emp where 1=1
        <if test="empno != null">
            and empno = #{empno}
        </if>
        <if test="ename != null and ename != ''">
            and ename like concat('%', #{ename}, '%')
        </if>
        <if test="job != null and job != ''">
            and job = #{job}
        </if>
        <if test="mgr != null">
            and mgr = #{mgr}
        </if>
        <if test="hiredate != null">
            and hiredate = #{hiredate}
        </if>
        <if test="sal != null">
            and sal = #{sal}
        </if>
        <if test="comm != null">
            and comm = #{comm}
        </if>
        <if test="deptno != null">
            and deptno = #{deptno}
        </if>
    </select>

</mapper>
```

测试代码：

```java
package com.arc.mybatis.test;

import com.arc.mybatis.mapper.EmpMapper5;
import com.arc.mybatis.pojo.Emp;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;

import java.io.IOException;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.List;

public class DynamicSqlTest {

    private SqlSession sqlSession;
    private EmpMapper5 mapper;

    @Before
    public void getSqlSession() {
        SqlSessionFactoryBuilder sqlSessionFactoryBuilder = new SqlSessionFactoryBuilder();
        InputStream resourceAsStream = null;
        try {
            resourceAsStream = Resources.getResourceAsStream("sqlMapConfig.xml");
        } catch (IOException e) {
            e.printStackTrace();
        }
        SqlSessionFactory sqlSessionFactory = sqlSessionFactoryBuilder.build(resourceAsStream);
        sqlSession = sqlSessionFactory.openSession(true);
        mapper = sqlSession.getMapper(EmpMapper5.class);
    }

    @After
    public void closeSqlSession() {
        sqlSession.close();
    }

    @Test
    public void findByConditionTest() throws Exception {
        Emp arg = new Emp();
        arg.setJob("SALESMAN");
        arg.setSal(1250.0);
        arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
        List<Emp> emps = mapper.findByCondition(arg);
        emps.forEach(System.out::println);
    }

}

```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select * from emp where 1=1 and job = ? and hiredate = ? and sal = ?
```



# 2. where 标签

用于处理 where 关键字和 and

```xml
<select id="findByCondition" resultType="emp">
    select * from emp
    <where>
        <if test="empno != null">
            and empno = #{empno}
        </if>
        <if test="ename != null and ename != ''">
            and ename like concat('%', #{ename}, '%')
        </if>
        <if test="job != null and job != ''">
            and job = #{job}
        </if>
        <if test="mgr != null">
            and mgr = #{mgr}
        </if>
        <if test="hiredate != null">
            and hiredate = #{hiredate}
        </if>
        <if test="sal != null">
            and sal = #{sal}
        </if>
        <if test="comm != null">
            and comm = #{comm}
        </if>
        <if test="deptno != null">
            and deptno = #{deptno}
        </if>
    </where>
</select>
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select * from emp WHERE job = ? and hiredate = ? and sal = ?
```



# 3. choose 标签

前面的 when 条件成立，后面的 when 就不再判断了。

接口新增：

```xml
List<Emp> findByCondition2(Emp emp);
```

mapper：

```xml
<select id="findByCondition2" resultType="emp">
    select * from emp
    <where>
        <choose>
            <when test="empno != null">
                and empno = #{empno}
            </when>
            <when test="ename != null and ename != ''">
                and ename = #{ename}
            </when>
            <when test="job != null and job != ''">
                and job = #{job}
            </when>
            <when test="mgr != null">
                and mgr = #{mgr}
            </when>
            <when test="hiredate != null">
                and hiredate = #{hiredate}
            </when>
            <when test="sal != null">
                and sal = #{sal}
            </when>
            <when test="comm != null">
                and comm = #{comm}
            </when>
            <when test="deptno != null">
                and deptno = #{deptno}
            </when>
        </choose>
    </where>
</select>
```

测试代码：

```java
@Test
public void findByCondition2Test() throws Exception {
    Emp arg = new Emp();
    arg.setJob("SALESMAN");
    arg.setSal(1250.0);
    arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
    List<Emp> emps = mapper.findByCondition2(arg);
    emps.forEach(System.out::println);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select * from emp WHERE job = ?
```

# 4. set 标签

接口新增：

```java
int updateEmpByCondition(Emp emp);
```

mapper：

```XML
<!-- int updateEmpByCondition(Emp emp); -->
<update id="updateEmpByCondition">
    update emp
    <set>
        <if test="ename != null and ename != ''">
            , ename = #{ename}
        </if>
        <if test="job != null and job != ''">
            , job = #{job}
        </if>
        <if test="mgr != null">
            , mgr = #{mgr}
        </if>
        <if test="hiredate != null">
            , hiredate = #{hiredate}
        </if>
        <if test="sal != null">
            , sal = #{sal}
        </if>
        <if test="comm != null">
            , comm = #{comm}
        </if>
        <if test="deptno != null">
            , deptno = #{deptno}
        </if>
    </set>
    where empno = #{empno}
</update>
```

测试代码：

```java
@Test
public void updateEmpByConditionTest() throws Exception {
    Emp arg = new Emp();
    arg.setEmpno(7654);
    arg.setJob("SALESMAN");
    arg.setSal(1250.0);
    arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
    int numAffectedRows = mapper.updateEmpByCondition(arg);
    System.out.println(numAffectedRows);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: update emp SET job = ? , hiredate = ? , sal = ? where empno = ?
```

# 5. trim 标签

1. trim 标签处理 set

接口新增：

```java
int updateEmpByCondition2(Emp emp);
```

mapper：

```xml
<update id="updateEmpByCondition2">
    update emp
    <!--
    prefix 要增加什么前缀
    prefixOverrides 要去除什么前缀
    suffix 要增加什么后缀
    suffixOverrides 要去除什么后缀
    set 是 trim 的一种特殊情况
    -->
    <trim prefix="set" suffixOverrides=",">
        <if test="ename != null and ename != ''">
            ename = #{ename},
        </if>
        <if test="job != null and job != ''">
            job = #{job},
        </if>
        <if test="mgr != null">
            mgr = #{mgr},
        </if>
        <if test="hiredate != null">
            hiredate = #{hiredate},
        </if>
        <if test="sal != null">
            sal = #{sal},
        </if>
        <if test="comm != null">
            comm = #{comm},
        </if>
        <if test="deptno != null">
            deptno = #{deptno},
        </if>
    </trim>
    where empno = #{empno}
</update>
```

测试代码：

```java
@Test
public void updateEmpByCondition2Test() throws Exception {
    Emp arg = new Emp();
    arg.setEmpno(7654);
    arg.setJob("SALESMAN");
    arg.setSal(1250.0);
    arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
    int numAffectedRows = mapper.updateEmpByCondition2(arg);
    System.out.println(numAffectedRows);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: update emp set job = ?, hiredate = ?, sal = ? where empno = ?
```
2. trim 标签处理 where

接口新增：

```java
List<Emp> findByCondition3(Emp emp);
```

mapper：

```xml
<select id="findByCondition3" resultType="emp">
    select * from emp
    <trim prefix="where" prefixOverrides="and">
        <if test="empno != null">
            and empno = #{empno}
        </if>
        <if test="ename != null and ename != ''">
            and ename = #{ename}
        </if>
        <if test="job != null and job != ''">
            and job = #{job}
        </if>
        <if test="mgr != null">
            and mgr = #{mgr}
        </if>
        <if test="hiredate != null">
            and hiredate = #{hiredate}
        </if>
        <if test="sal != null">
            and sal = #{sal}
        </if>
        <if test="comm != null">
            and comm = #{comm}
        </if>
        <if test="deptno != null">
            and deptno = #{deptno}
        </if>
    </trim>
</select>
```

测试代码：

```java
@Test
public void findByCondition3Test() throws Exception {
    Emp arg = new Emp();
    arg.setJob("SALESMAN");
    arg.setSal(1250.0);
    arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
    List<Emp> emps = mapper.findByCondition3(arg);
    emps.forEach(System.out::println);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select * from emp where job = ? and hiredate = ? and sal = ?
```

# 6. bind 标签

一般用于处理模糊查询的模板。
接口新增：

```xml
List<Emp> findEmpByEname(@Param("a") String name);
```

mapper：

```xml
<select id="findEmpByEname" resultType="emp">
    <bind name="likePattern" value="'%'+param1+'%'"/>
    select * from emp where ename like #{likePattern}
</select>
```

测试代码：

```java
@Test
public void findEmpByEnameTest() {
    List<Emp> emps = mapper.findEmpByEname("LA");
    emps.forEach(System.out::println);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select * from emp where ename like ?
DEBUG - ==> Parameters: %LA%(String)
```

# 7. sql 标签
定义 SQL 片段。
接口新增：

```xml
List<Emp> findByCondition4(Emp emp);
```

mapper：

```xml
<sql id="empColumn">empno,ename,job,mgr,hiredate,sal,comm,deptno</sql>
<sql id="baseSelect">select <include refid="empColumn"/> from emp</sql>
<select id="findByCondition4" resultType="emp">
    <include refid="baseSelect"/>
    <where>
        <if test="empno != null">
            and empno = #{empno}
        </if>
        <if test="ename != null and ename != ''">
            <bind name="likePattern" value="'%'+ename+'%'"/>
            and ename like #{likePattern}
        </if>
        <if test="job != null and job != ''">
            and job = #{job}
        </if>
        <if test="mgr != null">
            and mgr = #{mgr}
        </if>
        <if test="hiredate != null">
            and hiredate = #{hiredate}
        </if>
        <if test="sal != null">
            and sal = #{sal}
        </if>
        <if test="comm != null">
            and comm = #{comm}
        </if>
        <if test="deptno != null">
            and deptno = #{deptno}
        </if>
    </where>
</select>
```

测试代码：

```java
@Test
public void findByCondition4Test() throws Exception {
    Emp arg = new Emp();
    arg.setJob("SALESMAN");
    arg.setSal(1250.0);
    arg.setHiredate(new SimpleDateFormat("yyyy-MM-dd").parse("1981-09-28"));
    List<Emp> emps = mapper.findByCondition4(arg);
    emps.forEach(System.out::println);
}
```

debug 日志中打印的查询 SQL：

```
DEBUG - ==>  Preparing: select empno,ename,job,mgr,hiredate,sal,comm,deptno from emp WHERE job = ? and hiredate = ? and sal = ?
```

# 8. foreach 标签

接口新增：

```xml
List<Emp> findByEmpnos(int[] empnos);
List<Emp> findByEmpnos2(List<Integer> empnos);
```

mapper：

```xml
<!--
List<Emp> findByEmpnos(int[] empnos);
collection="array" 遍历的是集合或者是数组，参数是数组，collection中名字指定为array，参数是List集合，collection中名字指定为list
separator="," 多个元素取出的时候，用什么字符分隔
open="(" 以什么开头
close=")" 以什么开头
item="empno" 中间变量名
-->
<select id="findByEmpnos" resultType="emp">
    select * from emp where empno in
    <foreach collection="array" separator="," open="(" close=")" item="empno">
        #{empno}
    </foreach>
</select>

<!-- List<Emp> findByEmpnos2(List<Integer> empnos); -->
<select id="findByEmpnos2" resultType="emp">
    select * from emp where empno in
    <foreach collection="list" separator="," open="(" close=")" item="empno">
        #{empno}
    </foreach>
</select>
```

测试代码：

```java
@Test
public void findByEmpnosTest() {
    int[] empnos = {7369, 7521, 7900};
    List<Emp> emps = mapper.findByEmpnos(empnos);
    emps.forEach(System.out::println);
}

@Test
public void findByEmpnos2Test() {
    List<Integer> empnos = Arrays.asList(7369, 7521, 7900);
    List<Emp> emps = mapper.findByEmpnos2(empnos);
    emps.forEach(System.out::println);
}
```

debug 日志中打印的查询 SQL：

```
findByEmpnosTest 打印日志（片段）：

DEBUG - ==>  Preparing: select * from emp where empno in ( ? , ? , ? )
DEBUG - ==> Parameters: 7369(Integer), 7521(Integer), 7900(Integer)

findByEmpnos2Test 打印日志（片段）：
DEBUG - ==>  Preparing: select * from emp where empno in ( ? , ? , ? )
DEBUG - ==> Parameters: 7369(Integer), 7521(Integer), 7900(Integer)
```