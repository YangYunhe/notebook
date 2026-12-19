# DDL

# 1. 认识数据库表

表（Table）是数据库中数据存储最常见和最简单的一种形式，数据库可以将复杂的数据结构用较为简单的二维表来表示。二维表是由行和列组成的，分别都包含着数据，如表所示。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219134725133-1901277493.png)

每个表都是由若干行和列组成的，在数据库中表中的行被称为记录，表中的列被称为是这些记录的字段。

记录也被称为一行数据，是表里的一行。在关系型数据库的表里，一行数据是指一条完整的记录。

字段是表里的一列，用于保存每条记录的特定信息。如上表所示的学生信息表中的字段包括“学号”、“姓名”、“性别”和“年龄”。数据表的一列包含了某个特定字段的全部信息。


# 1. 数据库DDL

## 1.1 创建数据库

语法：

```sql 
CREATE {DATABASE | SCHEMA} [IF NOT EXISTS] db_name
    [create_option] ...

create_option: [DEFAULT] {
    CHARACTER SET [=] charset_name
  | COLLATE [=] collation_name
}
```


注意：

- 数据库名不能以数字开头
- 字母大小写不敏感

案例：

```sql 
# 创建名为 db1 的数据库
mysql> create database db1; 
# "Query OK"表示执行成功，"1 row affected"表示影响了一行，"(0.00 sec)"表示执行时间
Query OK, 1 row affected (0.00 sec)

# 建库时指定字符集
mysql> create database db2 CHARACTER SET gbk COLLATE gbk_chinese_ci;
Query OK, 1 row affected (0.00 sec)

```


## 1.2 查看数据库

```sql 
# 查看所有数据库
mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema | # 系统库，存储数据库内置对象的信息，如用户、权限等
| db1                | # 刚才创建的数据库
| mysql              | # 系统库，存储用户授权和权限相关信息，授权时会用到
| performance_schema | # 存储与性能相关的表数据
| sys                |
+--------------------+
5 rows in set (0.00 sec)

# 查看以名称以"db"开头的所有数据库
mysql> show databases like 'db%';
+----------------+
| Database (db%) |
+----------------+
| db1            |
| db2            |
| db3            |
+----------------+

```


## 1.3 查看数据库创建语句

```sql 
# 查看数据库创建语句
# \G：调整显示格式
# 当不指定字符集建库时，默认字符集为latin1
mysql> show create database db1\G
*************************** 1. row ***************************
       Database: db1
Create Database: CREATE DATABASE `db1` /*!40100 DEFAULT CHARACTER SET latin1 */
1 row in set (0.00 sec)

mysql> show create database db2\G
*************************** 1. row ***************************
       Database: db2
Create Database: CREATE DATABASE `db2` /*!40100 DEFAULT CHARACTER SET gbk */
1 row in set (0.00 sec)
```


## 1.4 切换数据库

```sql 
mysql> use db1;
Database changed
```


## 1.5 查看当前所在的数据库

```sql 
mysql> select database();
+------------+
| database() |
+------------+
| db1        |
+------------+
```


## 1.6 查看数据库下有哪些表

```sql 
# 查看当前数据库下有哪些表
mysql> show tables;
Empty set (0.00 sec)

# 查看其他数据库下有哪些表
mysql> show tables from db2;
Empty set (0.00 sec)
mysql> show tables in db2;
Empty set (0.00 sec)

# 也可以使用通配符
mysql> show tables from mysql like 'time_zone%';
+------------------------------+
| Tables_in_mysql (time_zone%) |
+------------------------------+
| time_zone                    |
| time_zone_leap_second        |
| time_zone_name               |
| time_zone_transition         |
| time_zone_transition_type    |
+------------------------------+

```


## 1.7 删除数据库

```sql 
mysql> drop database db1;
```

## 1.8 注释

```mysql
# 单行注释
-- 单行注释
/*
 * 多行注释
 */
```




# 2. 数据表DDL

```mysql
/*
建立一张用来存储学生信息的表
字段包含学号、姓名、性别，年龄、入学日期、班级，email 等信息
 */
CREATE TABLE t_student (
	sno INT(6), -- INT(n) 中的 n 代表显示长度
	sname VARCHAR(5), -- VARCHAR(n) 中的 n 代表该字段可以存储的最大字符数
	sex CHAR(1),
	age INT(3),
	enterdate DATE,
	classname VARCHAR(10),
	email VARCHAR(15)
);

-- 查看表的结构：展示表的字段详细信息
mysql> DESC t_student;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| sno       | int         | YES  |     | NULL    |       |
| sname     | varchar(5)  | YES  |     | NULL    |       |
| sex       | char(1)     | YES  |     | NULL    |       |
| age       | int         | YES  |     | NULL    |       |
| enterdate | date        | YES  |     | NULL    |       |
| classname | varchar(10) | YES  |     | NULL    |       |
| email     | varchar(15) | YES  |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+

-- 查看表中数据
mysql> SELECT * FROM t_student;

-- 查看建表语句
mysql> SHOW CREATE TABLE t_student;
/*
CREATE TABLE `t_student` (
  `sno` int DEFAULT NULL,
  `sname` varchar(5) DEFAULT NULL,
  `sex` char(1) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `enterdate` date DEFAULT NULL,
  `classname` varchar(10) DEFAULT NULL,
  `email` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
*/
```

