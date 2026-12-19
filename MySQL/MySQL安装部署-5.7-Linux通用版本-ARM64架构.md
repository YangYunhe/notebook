\# 创建 /etc/my.cnf，文件内容如下：

```properties
[client]
default-character-set = utf8mb4
socket = /opt/mysql/mysql.sock
port = 3306
user = root
password = 123456

[mysqld]
port = 3306
user = mysql
basedir = /opt/mysql
socket = /opt/mysql/mysql.sock
datadir = /opt/mysql/data
pid-file = /opt/mysql/mysql.pid
character_set_server = utf8mb4
character-set-client-handshake = FALSE
collation-server = utf8mb4_unicode_ci
default-storage-engine = INNODB
log_error = /opt/mysql/logs/error.log
max_connections = 800
max_connect_errors = 1000
#skip-name-resolve
#skip-networking
open_files_limit = 65535
#log_bin = mysql-bin
#slow_query_log_file = /opt/mysql/logs/mysql-slow.log
```



```bash
yum install -y libaio
yum -y install libatomic

wget https://obs.cn-north-4.myhuaweicloud.com/obs-mirror-ftp4/database/mysql-5.7.27-aarch64.tar.gz

tar -xvf mysql-5.7.27-aarch64.tar.gz
mv mysql-5.7.27-aarch64 mysql-5.7.27
ln -s mysql-5.7.27 mysql
rm -f mysql-5.7.27-aarch64.tar.gz

groupadd -r mysql && useradd -r -g mysql -s /sbin/nologin -M mysql
mkdir -p /opt/mysql/logs /opt/mysql/data 
chown -R mysql:mysql /opt/mysql*

# 环境变量
export MYSQL_HOME=/opt/mysql
export PATH=$MYSQL_HOME/bin:$PATH

mv /opt/mysql/my.cnf /opt/mysql/my.cnf.bak
chown -R mysql:mysql /etc/my.cnf

cp /opt/mysql-5.7.27/extra/libstdc++.so.6.0.24 /usr/lib64/
unlink /usr/lib64/libstdc++.so.6
ln -s /usr/lib64/libstdc++.so.6.0.24 /usr/lib64/libstdc++.so.6

mysqld --initialize-insecure  --user=mysql

cp /opt/mysql/support-files/mysql.server /etc/init.d/mysqld

# 编辑 /etc/init.d/mysqld
basedir=/opt/mysql
datadir=/opt/mysql/data

/etc/init.d/mysqld start

# 停止 MySQ L服务
# /etc/init.d/mysqld stop
# 重启 MySQL 服务
# /etc/init.d/mysqld restart
```