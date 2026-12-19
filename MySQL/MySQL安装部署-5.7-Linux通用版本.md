环境说明：

- Linux系统：CentOS-7.9
- MySQL版本：5.7.44
- 本文使用的安装包：mysql-5.7.44-linux-glibc2.12-x86_64.tar.gz

软件下载：

- MySQL全部版本下载地址：https://downloads.mysql.com/archives/community/

官网地址：

- https://dev.mysql.com/doc/refman/5.7/en/binary-installation.html



创建 /etc/my.cnf 文件，内容如下：

```properties
[client]
default-character-set=utf8mb4
prompt=(\\u@\\h) [\\d]>\\_

[mysql]
default-character-set=utf8mb4

[mysqld]
port=3306
user=mysql
datadir=/data/mysql
log_error=error.log
character_set_server=utf8mb4
character-set-client-handshake=FALSE
collation-server=utf8mb4_unicode_ci
```



安装过程：

```bash
# 添加用户和组、解压安装包、修改权限、修改属主等操作
$> groupadd mysql
$> useradd -r -g mysql -s /bin/false mysql
$> cd /usr/local
$> tar zxvf mysql-5.7.44-linux-glibc2.12-x86_64.tar.gz
$> ln -s /usr/local/mysql-5.7.44-linux-glibc2.12-x86_64 /usr/local/mysql
$> cd mysql
$> mkdir -p /data/mysql
$> chmod 750 /data/mysql
$> chown -R mysql:mysql . /data/mysql

# 初始化
$> bin/mysqld --initialize --user=mysql

# 实际上不用配置文件也可以，只要在初始化参数中添加对应的配置即可，比如：
# bin/mysqld --initialize --user=mysql --basedir=/opt/mysql --datadir=/data/mysql

# --initialize 这样初始化数据库之后
# 会给 root 用户生成临时密码（显示到屏幕上，并且会往日志中记一份）
# 有密码复杂度校验，长度：超过 12 位，复杂度：大小写字母数字特殊符号混乱组合
# 密码过期时间 180天

# --initialize-insecure 
# 创建一个空密码
# 不对密码进行复杂性校验
# 密码不会自动过期

$> bin/mysql_ssl_rsa_setup
$> chown -R root .

# 初始化之后在提前设置的 data 目录会生成如下文件
# 要检查 error.log 查看其中是否有错误信息
[root@mysql01 mysql]# ll /data/mysql/
total 110664
-rw-r----- 1 mysql mysql       56 2020-04-29 11:26 auto.cnf
-rw------- 1 mysql mysql     1680 2020-04-29 11:26 ca-key.pem
-rw-r--r-- 1 mysql mysql     1112 2020-04-29 11:26 ca.pem
-rw-r--r-- 1 mysql mysql     1112 2020-04-29 11:26 client-cert.pem
-rw------- 1 mysql mysql     1676 2020-04-29 11:26 client-key.pem
-rw-r----- 1 mysql mysql      931 2020-04-29 11:26 error.log
-rw-r----- 1 mysql mysql      425 2020-04-29 11:26 ib_buffer_pool
-rw-r----- 1 mysql mysql 12582912 2020-04-29 11:26 ibdata1
-rw-r----- 1 mysql mysql 50331648 2020-04-29 11:26 ib_logfile0
-rw-r----- 1 mysql mysql 50331648 2020-04-29 11:26 ib_logfile1
drwxr-x--- 2 mysql mysql     4096 2020-04-29 11:26 mysql
drwxr-x--- 2 mysql mysql     8192 2020-04-29 11:26 performance_schema
-rw------- 1 mysql mysql     1676 2020-04-29 11:26 private_key.pem
-rw-r--r-- 1 mysql mysql      452 2020-04-29 11:26 public_key.pem
-rw-r--r-- 1 mysql mysql     1112 2020-04-29 11:26 server-cert.pem
-rw------- 1 mysql mysql     1680 2020-04-29 11:26 server-key.pem
drwxr-x--- 2 mysql mysql     8192 2020-04-29 11:26 sys

# 启动服务
$> cp support-files/mysql.server /etc/init.d/mysql.server
$> /etc/init.d/mysql.server start
Starting MySQL. SUCCESS!

# 停止 MySQ L服务
# /etc/init.d/mysql.server stop
# 重启 MySQL 服务
# /etc/init.d/mysql.server restart

# 设置开机启动
$> chkconfig --add mysql.server
$> chkconfig --list mysql.server
# 禁止开机启动
# chkconfig --del mysql.server
mysql.server    0:off   1:off   2:on    3:on    4:on    5:on    6:off

# 设置环境变量，编辑文件 /etc/profile
export MYSQL_HOME=/usr/local/mysql
export PATH=$MYSQL_HOME/bin:$PATH
$> source /etc/profile

# 查询临时密码
$> cat /data/mysql/error.log | grep "temporary password"
2024-07-06T08:04:23.068438Z 1 [Note] A temporary password is generated for root@localhost: gim-V+=#g9lh
# 登陆 MySQL
$> mysql -uroot -p"gim-V+=#g9lh"
# 修改密码
> SET PASSWORD = '123456';
# 允许远程连接
> USE mysql;
> UPDATE user SET host = '%' WHERE user = 'root';
> FLUSH PRIVILEGES;
> EXIT;

# 编辑 /etc/my.cnf，新增客户端配置，这样以后在服务上可以直接 mysql 命令进入 SQL 命令行界面
[client]
user=root
password=123456
```