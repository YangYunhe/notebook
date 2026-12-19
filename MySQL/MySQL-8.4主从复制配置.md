主库配置文件：

```properties
[client]
default-character-set=utf8mb4

[mysql]
default-character-set=utf8mb4
prompt=(\\u@\\h) [\\d]>\\_

[mysqld]
server-id=13
port=3306
user=mysql
datadir=/data/mysql_3306/data
log_error=/data/mysql_3306/log/mysql.log
character-set-server=utf8mb4
collation-server=utf8mb4_unicode_ci
lower-case-table-names=1
mysql_native_password=ON
binlog_format=ROW
binlog_expire_logs_auto_purge=ON
# 30 day
binlog_expire_logs_seconds=2592000
# 1 GiB
max_binlog_size=1073741824
gtid_mode=ON
enforce_gtid_consistency=ON
```



从库配置文件（除了 server-id 都一样）：

```properties
server-id=14
```



主库操作：

```sql
# 创建复制数据专用用户
CREATE USER 'replica'@'%' IDENTIFIED WITH mysql_native_password BY '123456';
GRANT REPLICATION SLAVE ON *.* TO 'replica'@'%';
FLUSH PRIVILEGES;

# 锁定所有表并防止数据写入
FLUSH TABLES WITH READ LOCK;

# 查看主库的状态
SHOW BINARY LOG STATUS;

+---------------+----------+--------------+------------------+------------------------------------------+
| File          | Position | Binlog_Do_DB | Binlog_Ignore_DB | Executed_Gtid_Set                        |
+---------------+----------+--------------+------------------+------------------------------------------+
| binlog.000001 |     2125 |              |                  | bab09fc1-04a9-11f0-ab08-000c29ebe6c2:1-6 |
+---------------+----------+--------------+------------------+------------------------------------------+
```



从库操作：

```sql
CHANGE REPLICATION SOURCE TO
SOURCE_HOST='10.0.0.13',  
SOURCE_PORT=3306,           
SOURCE_USER='replica',             
SOURCE_PASSWORD='123456',
SOURCE_LOG_FILE='binlog.000001',
SOURCE_LOG_POS=2125;

# 启动备份
START REPLICA;

# 查看复制状态
SHOW REPLICA STATUS\G

# 关注这 6 行数据，没有报错、两个 Running 都是 Yes
Replica_IO_Running: Yes
Replica_SQL_Running: Yes
Last_IO_Errno: 0
Last_IO_Error: 
Last_SQL_Errno: 0
Last_SQL_Error:
```



主库操作：

```sql
# 释放表锁
UNLOCK TABLES;
```