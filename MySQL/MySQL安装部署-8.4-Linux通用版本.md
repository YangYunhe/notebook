环境说明：

- Linux系统：CentOS-7.9
- MySQL版本：8.4.1
- 本文使用的安装包：mysql-8.4.1-linux-glibc2.17-x86_64.tar.xz

软件下载：

- MySQL全部版本下载地址：https://downloads.mysql.com/archives/community/

官网地址：

- https://dev.mysql.com/doc/refman/8.4/en/binary-installation.html



安装过程：

```bash
# 编辑 /etc/my.cnf，全部内容如下：
[mysql]
prompt=(\\u@\\h) [\\d]>\\_

[mysqld]
port=3306
user=mysql
datadir=/data/mysql
log_error=error.log

$> groupadd mysql
$> useradd -r -g mysql -s /bin/false mysql
$> cd /usr/local
$> tar xvf mysql-8.4.1-linux-glibc2.17-x86_64.tar.xz
$> ln -s /usr/local/mysql-8.4.1-linux-glibc2.17-x86_64 mysql
$> cd mysql
$> mkdir -p /data/mysql
$> chmod 750 /data/mysql
$> chown -R mysql:mysql . /data/mysql
$> bin/mysqld --initialize --user=mysql
$> chown -R root .
$> cp support-files/mysql.server /etc/init.d/mysql.server
$> /etc/init.d/mysql.server start
Starting MySQL. SUCCESS!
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
2024-07-06T08:19:33.946961Z 6 [Note] [MY-010454] [Server] A temporary password is generated for root@localhost: r5D#MesTSyDa
# 登陆 MySQL
$> mysql -uroot -p"r5D#MesTSyDa"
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