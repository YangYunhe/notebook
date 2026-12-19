```bash
[root@sdp ~]# mysql --help --verbose | grep my.cnf | tail -1
/etc/my.cnf /etc/mysql/my.cnf /usr/local/mysql/etc/my.cnf /usr/local/mysql/my.cnf ~/.my.cnf
```

MySQL 服务启动的时候依次读取以下配置文件：

- /etc/my.cnf
- /etc/mysql/my.cnf
- /usr/local/mysql/etc/my.cnf
- /usr/local/mysql/my.cnf
- ~/.my.cnf

如果某配置在这些文件中都存在，则遵循参数替换原则，即后出现的参数会替换掉之前出现的参数。



配置文件中的标签说明：

- [mysql]：此标签下的配置用于设置使用命令行登陆到 MySQL 后的配置
- [mysqld]：MySQL 服务启动时使用的配置
- [client]：客户端配置，客户端访问服务端时使用的配置



查看所有的默认配置：

```bash
mysqld --help --verbose
```

在 MySQL 中查看已经生效的配置：

```sql
SHOW VARIABLES;
SHOW VARIABLES LIKE 'log_error';
SHOW VARIABLES LIKE 'innodb%';
SHOW VARIABLES LIKE '%log%';
```



配置的作用域：

- 会话级别：配置修改后仅在当前连接中生效
- 全局级别：配置修改后全局生效



修改配置：

```sql
-- 默认的作用域的 SESSION
SHOW [SESSION] VARIABLES LIKE 'long_query_time';
SHOW GLOBAL VARIABLES LIKE 'long_query_time';

SET [SESSION] long_query_time = 1.5;
# 设置全局配置，不会影响到已经存在的连接，影响的是修改之后新创建的连接
# 所以修改完之后已经连接的会话中的配置是不会生效的，除非重连一下
SET GLOBAL long_query_time = 1.5;
```



配置的只读性：

- 只读参数只能通过修改配置文件然后重启服务的方式进行修改
- 可修改参数则可以使用 SET 命令在线修改
- 所有参数的修改都不持久化

```sql
(root@localhost) [(none)]> SET GLOBAL datadir = '/var/lib/mysql';
ERROR 1238 (HY000): Variable 'datadir' is a read only variable
```



MySQL 5.7 新特性：有专门的表用于存储配置和值：

- performance_schema.global_variables
- performance_schema.session_variables
- performance_schema.variables_by_thread



登陆 MySQL 后，使用 SHOW GLOBAL VARIABLES 可以查询到所有的全局参数，而使用 SHOW VARIABLES 只能查询到当前连接的 SESSION 级别的参数，要查看所有连接的 SESSION 级别的参数，就可以使用 performance_schema.variables_by_thread 这张表。

```sql
-- 查看当前连接的 ID
(root@localhost) [performance_schema]> SELECT CONNECTION_ID();
+-----------------+
| CONNECTION_ID() |
+-----------------+
|               5 |
+-----------------+
1 row in set (0.00 sec)

-- 查看所有连接对 MySQL 的操作记录
-- ID = CONNECTION_ID;
(root@localhost) [performance_schema]> SHOW PROCESSLIST;
+----+------+-----------+--------------------+---------+------+----------+------------------+
| Id | User | Host      | db                 | Command | Time | State    | Info             |
+----+------+-----------+--------------------+---------+------+----------+------------------+
|  5 | root | localhost | performance_schema | Query   |    0 | starting | SHOW PROCESSLIST |
+----+------+-----------+--------------------+---------+------+----------+------------------+
1 row in set (0.00 sec)

-- 线程 ID 在 performance_schema.threads 表中查询
-- performance_schema.threads.PROCESSLIST_ID = CONNECTION_ID
-- THREAD_ID MySQL 内部维护的进程号
-- THREAD_OS_ID 对应的操作系统进程号
(root@localhost) [performance_schema]> SELECT * FROM performance_schema.threads WHERE THREAD_ID = 31\G
*************************** 1. row ***************************
          THREAD_ID: 31
               NAME: thread/sql/one_connection
               TYPE: FOREGROUND
     PROCESSLIST_ID: 5
   PROCESSLIST_USER: root
   PROCESSLIST_HOST: localhost
     PROCESSLIST_DB: performance_schema
PROCESSLIST_COMMAND: Query
   PROCESSLIST_TIME: 0
  PROCESSLIST_STATE: Sending data
   PROCESSLIST_INFO: SELECT * FROM performance_schema.threads WHERE THREAD_ID = 31
   PARENT_THREAD_ID: NULL
               ROLE: NULL
       INSTRUMENTED: YES
            HISTORY: YES
    CONNECTION_TYPE: Socket
       THREAD_OS_ID: 1625
1 row in set (0.00 sec)

-- 查询每个会话的参数
(root@localhost) [performance_schema]> SELECT * FROM performance_schema.variables_by_thread WHERE variable_name = 'long_query_time';
+-----------+-----------------+----------------+
| THREAD_ID | VARIABLE_NAME   | VARIABLE_VALUE |
+-----------+-----------------+----------------+
|        31 | long_query_time | 10.000000      |
+-----------+-----------------+----------------+
```