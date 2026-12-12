普通模式，也称为传统 DAO 模式，就是在传统 DAO 模式下，定义接口和实现类，如 interface EmpDao、 class EmpDaoImpl implements EmpDao。在实现类中，用 SqlSession 对象调用 select、insert、delete、update 等方法实现。目前极为少见这种开发模式，在传统模式下，我们需要知道 SqlSession 对象实现 CURD 和参数传递的处理。

# 1. SqlSession 查询的三种方式

SqlSession 对象本身的 API中 就有三个查询方法，分别能够实现如下查询方式：

1. 返回单个对象 selectOne
2. 返回对象List集合 selectList
3. 返回对象Map集合 selectMap



创建Emp实体类：

```java
package com.arc.mybatis.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.Date;

@NoArgsConstructor
@AllArgsConstructor
@Data
public class Emp implements Serializable {

    private Integer empno;
    private String ename;
    private String job;
    private Integer mgr;
    private Date hiredate;
    private Double sal;
    private Double comm;
    private Integer deptno;

}
```

准备Mapper映射文件：

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
        PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
        "http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<!-- 多个 mapper 文件不能使用相同的 namespace -->
<mapper namespace="EmpMapper">

    <!--
        返回单个对象
        public Emp getEmpByEmpno();
        id 相当于方法名
        resultType 相当于返回值类型
            代表 sql 语句的查询结果用哪个类来进行封装
            如果返回值类型是集合，这里写的也是集合中的元素对应的类，不是集合本身作为类型
        paramaterType 参数类型
        SQL 语句就是具体的方法体的实现
    -->
    <select id="findOne" resultType="emp">
        select * from emp where empno = 7499
    </select>

    <!--
        返回多个对象List集合
        查询全部的员工信息
        public List<Emp> findAll()
    -->
    <select id="findAll" resultType="emp">
        select * from emp
    </select>

    <!--
        返回多个对象的Map集合
        把查询出来的数据中的某一列作为键，整条数据封装的对象作为值
        public Map<key,Emp> findEmpMap()
            <empno, Emp>
            <key,Emp>
    -->
    <select id="findEmpMap" resultType="map">
        select * from emp
    </select>
</mapper>
```



sqlMapConfig.xml 中导入 EmpMapper 映射文件：

```XML
<!-- 加载 mapper 映射文件 -->
<mappers>
	<mapper resource="com/arc/mybatis/mapper/EmpMapper.xml"/>
</mappers>
```



测试代码：

```java
package com.arc.mybatis.test;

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
import java.util.List;
import java.util.Map;
import java.util.Set;

public class DaoModelTest {

    private SqlSession sqlSession;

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
        sqlSession = sqlSessionFactory.openSession();
    }

    @After
    public void closeSqlSession() {
        sqlSession.close();
    }

    @Test
    public void selectOneTest() {
        // 查询单个对象
        Emp emp = sqlSession.selectOne("findOne");
        System.out.println(emp);
        // 输出：Emp(empno=7499, ename=ALLEN, job=SALESMAN, mgr=7698, hiredate=Fri Feb 20 00:00:00 CST 1981, sal=1600.0, comm=300.0, deptno=30)
    }

    @Test
    public void selectAll() {
        // 查询多个对象的 List 集合
        // 如果其他的 mapper 文件中也有 id = findAll 的配置，则要指定执行哪个 namespace 中的方法
        List<Emp> emp = sqlSession.selectList("EmpMapper.findAll");
        emp.forEach(System.out::println);
        /*
         * Emp(empno=7369, ename=SMITH, job=CLERK, mgr=7902, hiredate=Wed Dec 17 00:00:00 CST 1980, sal=800.0, comm=null, deptno=20)
         * Emp(empno=7499, ename=ALLEN, job=SALESMAN, mgr=7698, hiredate=Fri Feb 20 00:00:00 CST 1981, sal=1600.0, comm=300.0, deptno=30)
         * Emp(empno=7521, ename=WARD, job=SALESMAN, mgr=7698, hiredate=Sun Feb 22 00:00:00 CST 1981, sal=1250.0, comm=500.0, deptno=30)
         * Emp(empno=7566, ename=JONES, job=MANAGER, mgr=7839, hiredate=Thu Apr 02 00:00:00 CST 1981, sal=2975.0, comm=null, deptno=20)
         * Emp(empno=7654, ename=MARTIN, job=SALESMAN, mgr=7698, hiredate=Mon Sep 28 00:00:00 CST 1981, sal=1250.0, comm=1400.0, deptno=30)
         * Emp(empno=7698, ename=BLAKE, job=MANAGER, mgr=7839, hiredate=Fri May 01 00:00:00 CST 1981, sal=2850.0, comm=null, deptno=30)
         * Emp(empno=7782, ename=CLARK, job=MANAGER, mgr=7839, hiredate=Tue Jun 09 00:00:00 CST 1981, sal=2450.0, comm=null, deptno=10)
         * Emp(empno=7788, ename=SCOTT, job=ANALYST, mgr=7566, hiredate=Sun Apr 19 00:00:00 CDT 1987, sal=3000.0, comm=null, deptno=20)
         * Emp(empno=7839, ename=KING, job=PRESIDENT, mgr=null, hiredate=Tue Nov 17 00:00:00 CST 1981, sal=5000.0, comm=null, deptno=10)
         * Emp(empno=7844, ename=TURNER, job=SALESMAN, mgr=7698, hiredate=Tue Sep 08 00:00:00 CST 1981, sal=1500.0, comm=0.0, deptno=30)
         * Emp(empno=7876, ename=ADAMS, job=CLERK, mgr=7788, hiredate=Sat May 23 00:00:00 CDT 1987, sal=1100.0, comm=null, deptno=20)
         * Emp(empno=7900, ename=JAMES, job=CLERK, mgr=7698, hiredate=Thu Dec 03 00:00:00 CST 1981, sal=950.0, comm=null, deptno=30)
         * Emp(empno=7902, ename=FORD, job=ANALYST, mgr=7566, hiredate=Thu Dec 03 00:00:00 CST 1981, sal=3000.0, comm=null, deptno=20)
         * Emp(empno=7934, ename=MILLER, job=CLERK, mgr=7782, hiredate=Sat Jan 23 00:00:00 CST 1982, sal=1300.0, comm=null, deptno=10)
         */
    }

    @Test
    public void testSelectMap() {
        Map<Integer, Emp> empMap = sqlSession.selectMap("findEmpMap", "EMPNO");
        Set<Integer> empnos = empMap.keySet();
        for (Integer empno : empnos) {
            System.out.println(empno + ": " + empMap.get(empno));
        }
        /*
         * 输出：
         * 7521: {ENAME=WARD, COMM=500.0, HIREDATE=1981-02-22, EMPNO=7521, MGR=7698, JOB=SALESMAN, DEPTNO=30, SAL=1250.0}
         * 7844: {ENAME=TURNER, COMM=0.0, HIREDATE=1981-09-08, EMPNO=7844, MGR=7698, JOB=SALESMAN, DEPTNO=30, SAL=1500.0}
         * 7876: {ENAME=ADAMS, HIREDATE=1987-05-23, EMPNO=7876, MGR=7788, JOB=CLERK, DEPTNO=20, SAL=1100.0}
         * 7654: {ENAME=MARTIN, COMM=1400.0, HIREDATE=1981-09-28, EMPNO=7654, MGR=7698, JOB=SALESMAN, DEPTNO=30, SAL=1250.0}
         * 7782: {ENAME=CLARK, HIREDATE=1981-06-09, EMPNO=7782, MGR=7839, JOB=MANAGER, DEPTNO=10, SAL=2450.0}
         * 7369: {ENAME=SMITH, HIREDATE=1980-12-17, EMPNO=7369, MGR=7902, JOB=CLERK, DEPTNO=20, SAL=800.0}
         * 7499: {ENAME=ALLEN, COMM=300.0, HIREDATE=1981-02-20, EMPNO=7499, MGR=7698, JOB=SALESMAN, DEPTNO=30, SAL=1600.0}
         * 7788: {ENAME=SCOTT, HIREDATE=1987-04-19, EMPNO=7788, MGR=7566, JOB=ANALYST, DEPTNO=20, SAL=3000.0}
         * 7566: {ENAME=JONES, HIREDATE=1981-04-02, EMPNO=7566, MGR=7839, JOB=MANAGER, DEPTNO=20, SAL=2975.0}
         * 7698: {ENAME=BLAKE, HIREDATE=1981-05-01, EMPNO=7698, MGR=7839, JOB=MANAGER, DEPTNO=30, SAL=2850.0}
         * 7900: {ENAME=JAMES, HIREDATE=1981-12-03, EMPNO=7900, MGR=7698, JOB=CLERK, DEPTNO=30, SAL=950.0}
         * 7902: {ENAME=FORD, HIREDATE=1981-12-03, EMPNO=7902, MGR=7566, JOB=ANALYST, DEPTNO=20, SAL=3000.0}
         * 7934: {ENAME=MILLER, HIREDATE=1982-01-23, EMPNO=7934, MGR=7782, JOB=CLERK, DEPTNO=10, SAL=1300.0}
         * 7839: {ENAME=KING, HIREDATE=1981-11-17, EMPNO=7839, JOB=PRESIDENT, DEPTNO=10, SAL=5000.0}
         */
    }

}
```



# 2. SqlSession 传递参数的三种方式

1. 单个基础数据类型作为参数
2. 多个基础数据类型的 map 集合作为参数
3. 引用类型作为参数

Mapper映射文件：

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
        PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
        "http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<!-- 多个 mapper 文件不能使用相同的 namespace -->
<mapper namespace="EmpMapper2">

    <!--
        参数为一个基本数据类型
        根据员工工号查询员工的全部信息，返回单个员工对象
        public Emp findByEmpno(int empno);
        parameterType 在有参数情况下也可以省略不写，mybatis 可以根据实际情况自动判断
        如果要写 parameterType，那么就要写对
        在SQL语句上可以使用${}、#{}代表参数的占位
        如果参数是单个基本数据类型，{}中名字可以随便写，见名知意
        ${} 代表 mybatis 底层使用 Statment 语句对象，参数是以字符串拼接的形式设置
        #{} 代表 mybatis 底层使用的 preparedStatment 语句对象，参数使用?作为占位符处理
        #{} 常用
        这里的 parameterType="int" 中，int 是 mybatis 内置的一个别名，本质上是 Integer
    -->
    <select id="findByEmpno" resultType="emp" parameterType="int">
        select * from emp where empno = #{empno}
    </select>

    <!--
        参数为map集合
        查询指定部门号和指定最低薪资的员工信息
        20号部门且工资在1500以上的员工信息
        public List<Emp> findEmpByDeptnoAndSal(int deptno, double sal);
        大于号（>）、小于号（<）最好要进行转译处理为：&gt; &lt;
        Map<String, Object> args = new HashMap<>();
        args.put("deptno", 20);
        args.put("sal", 1500.0);
        #{}中写的是map集合中,参数的键
    -->
    <select id="findEmpByDeptnoAndSal" resultType="emp" parameterType="map">
        select * from emp where deptno = #{deptno} and sal &gt;= #{sal}
    </select>

    <!--
        参数为对象，从 emp 对象中获取 deptno 和 sal 属性
        参数是自定义的类型，那么#{}中写的是参数的属性名
    -->
    <select id="findEmpByDeptnoAndSal2" resultType="emp" parameterType="emp">
        select * from emp where deptno = #{deptno} and sal &gt;= #{sal}
    </select>
</mapper>
```

sqlMapConfig.xml 中导入 EmpMapper 映射文件：

```XML
<!-- 加载 mapper 映射文件 -->
<mappers>
	<mapper resource="com/arc/mybatis/mapper/EmpMapper2.xml"/>
</mappers>
```

测试类：

```java
package com.arc.mybatis.test;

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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DaoModelTest2 {

    private SqlSession sqlSession;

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
        sqlSession = sqlSessionFactory.openSession();
    }

    @After
    public void closeSqlSession() {
        sqlSession.close();
    }

    @Test
    public void singleArgTest() {
        // 测试单个基本数据类型作为参数
        Emp emp = sqlSession.selectOne("findByEmpno", 7499);
        System.out.println(emp);
        // 输出：Emp(empno=7499, ename=ALLEN, job=SALESMAN, mgr=7698, hiredate=Fri Feb 20 00:00:00 CST 1981, sal=1600.0, comm=300.0, deptno=30)
    }

    @Test
    public void mapArgTest() {
        // 测试Map集合作为参数
        Map<String, Object> args = new HashMap<>();
        args.put("deptno", 20);
        args.put("sal", 3000.0);
        List<Emp> emps = sqlSession.selectList("findEmpByDeptnoAndSal", args);
        emps.forEach(System.out::println);
        /*
         * Emp(empno=7788, ename=SCOTT, job=ANALYST, mgr=7566, hiredate=Sun Apr 19 00:00:00 CDT 1987, sal=3000.0, comm=null, deptno=20)
         * Emp(empno=7902, ename=FORD, job=ANALYST, mgr=7566, hiredate=Thu Dec 03 00:00:00 CST 1981, sal=3000.0, comm=null, deptno=20)
         */
    }

    @Test
    public void empArgTest() {
        // 测试Map集合作为参数
        Emp arg = new Emp();
        arg.setDeptno(10);
        arg.setSal(2000.0);
        List<Emp> emps = sqlSession.selectList("findEmpByDeptnoAndSal2", arg);
        emps.forEach(System.out::println);
        /*
         * Emp(empno=7782, ename=CLARK, job=MANAGER, mgr=7839, hiredate=Tue Jun 09 00:00:00 CST 1981, sal=2450.0, comm=null, deptno=10)
         * Emp(empno=7839, ename=KING, job=PRESIDENT, mgr=null, hiredate=Tue Nov 17 00:00:00 CST 1981, sal=5000.0, comm=null, deptno=10)
         */
    }

}
```



下面是一些为常见的 Java 类型内建的类型别名。它们都是不区分大小写的，注意，为了应对原始类型的命名重复，采取了特殊的命名风格。

| 别名                      | 映射的类型   |
| ------------------------- | ------------ |
| _byte                     | byte         |
| _char (since 3.5.10)      | char         |
| _character (since 3.5.10) | char         |
| _long                     | long         |
| _short                    | short        |
| _int                      | int          |
| _integer                  | int          |
| _double                   | double       |
| _float                    | float        |
| _boolean                  | boolean      |
| string                    | String       |
| byte                      | Byte         |
| char (since 3.5.10)       | Character    |
| character (since 3.5.10)  | Character    |
| long                      | Long         |
| short                     | Short        |
| int                       | Integer      |
| integer                   | Integer      |
| double                    | Double       |
| float                     | Float        |
| boolean                   | Boolean      |
| date                      | Date         |
| decimal                   | BigDecimal   |
| bigdecimal                | BigDecimal   |
| biginteger                | BigInteger   |
| object                    | Object       |
| date[]                    | Date[]       |
| decimal[]                 | BigDecimal[] |
| bigdecimal[]              | BigDecimal[] |
| biginteger[]              | BigInteger[] |
| object[]                  | Object[]     |
| map                       | Map          |
| hashmap                   | HashMap      |
| list                      | List         |
| arraylist                 | ArrayList    |
| collection                | Collection   |
| iterator                  | Iterator     |



# 3. SqlSession 完成 DML 所有操作

Mapper映射文件：

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
        PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
        "http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<mapper namespace="EmpMapper3">

    <!--
        增删方法的返回值类型都是 int
        resultType 就无需指定了
        insert update delete 标签中没有 resultType 属性
        但是仍然可以有paramaterType
    -->

    <!--增加方法
        public int addEmp(Emp emp);
    -->
    <insert id="addEmp" parameterType="emp">
        insert into emp values (#{empno},#{ename},#{job},#{mgr},#{hiredate},#{sal},#{comm},#{deptno})
    </insert>

    <!--修改
        根据工号修改员工姓名
        public int updateEmp(Emp emp);
    -->
    <update id="updateEmp" parameterType="emp">
        update emp set ename = #{ename} where empno = #{empno}
    </update>

    <!--删除
        删除大于给定工号的员工信息
        public int deleteEmp(int empno)
    -->
    <select id="deleteEmp" parameterType="int">
        delete from emp where empno &gt;= #{empno}
    </select>
</mapper>
```

sqlMapConfig.xml 中导入 EmpMapper 映射文件，配置略。

测试代码：

```java
package com.arc.mybatis.test;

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
import java.util.Date;

public class DaoModelTest3 {

    private SqlSession sqlSession;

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
    }

    @After
    public void closeSqlSession() {
        sqlSession.close();
    }

    @Test
    public void testInsert() {
        Emp emp = new Emp(10000, "张三", "SALESMAN", 7839, new Date(), 3100.0, 200.0, 10);
        int rows = sqlSession.insert("addEmp", emp);
        System.out.println(rows);
        Emp newEmp = sqlSession.selectOne("EmpMapper2.findByEmpno", 10000);
        System.out.println(newEmp);
        /*
         * 输出：
         * 1
         * Emp(empno=10000, ename=张三, job=SALESMAN, mgr=7839, hiredate=Wed Mar 18 00:00:00 CST 2026, sal=3100.0, comm=200.0, deptno=10)
         */
        /*
         * 手动提交事务：sqlSession.commit();
         * 自动提交事务，在创建 sqlSession 的时候设置：sqlSession = factory.openSession(true); 设置事务自动提交
         */
    }

    @Test
    public void testUpdate() {
        Emp emp = new Emp();
        emp.setEname("小明");
        emp.setEmpno(10000);
        int rows = sqlSession.update("updateEmp", emp);
        System.out.println(rows);
        Emp newEmp = sqlSession.selectOne("EmpMapper2.findByEmpno", 10000);
        System.out.println(newEmp);
        /*
         * 1
         * Emp(empno=10000, ename=小明, job=SALESMAN, mgr=7839, hiredate=Wed Mar 18 00:00:00 CST 2026, sal=3100.0, comm=200.0, deptno=10)
         */
    }

    @Test
    public void testDelete() {
        int rows = sqlSession.delete("deleteEmp", 10000);
        System.out.println(rows);
        /*
         * 输出：1
         */
    }

}
```
