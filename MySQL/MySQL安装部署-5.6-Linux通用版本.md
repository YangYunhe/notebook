环境说明：

- Linux系统：CentOS-7.9
- MySQL版本：5.6.51
- 本文使用的安装包：mysql-5.6.51-linux-glibc2.12-x86_64.tar.gz

软件下载：

- MySQL全部版本下载地址：https://downloads.mysql.com/archives/community/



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
$> tar zxvf mysql-5.6.51-linux-glibc2.12-x86_64.tar.gz
$> ln -s /usr/local/mysql-5.6.51-linux-glibc2.12-x86_64 mysql
$> cd mysql
$> chown -R mysql .
$> chgrp -R mysql .
$> mkdir -p /data/mysql
$> chown -R mysql:mysql /data/mysql
# 初始化数据库
# 如果报错：FATAL ERROR: please install the following Perl modules before executing scripts/mysql_install_db:
# Data::Dumper
# 执行命令：yum install -y perl-Data-Dumper
$> scripts/mysql_install_db --user=mysql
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
# 执行 mysql 命令直接进入命令行
$> mysql

# 修改 root 密码
> SET password = PASSWORD('123456');
> EXIT;

# 编辑 /etc/my.cnf，新增客户端配置，这样以后在服务上可以直接 mysql 命令进入 SQL 命令行界面
[client]
user=root
password=123456
```