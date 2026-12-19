旧版本 MySQL 5.6 相关信息

```bash
# basedir /usr/local
~ ll /usr/local | grep mysql
lrwxrwxrwx   1 root root    7 Jul  6 17:09 mysql -> mysql56
lrwxrwxrwx   1 root root   35 Jul  6 17:09 mysql56 -> mysql-5.6.51-linux-glibc2.12-x86_64
drwxr-xr-x  13 root mysql 223 Jul  6 15:40 mysql-5.6.51-linux-glibc2.12-x86_64

# datadir /data/mysql

# 服务启动脚本 /etc/init.d/mysql.server
~ ll /etc/init.d/ | grep mysql
-rwxr-xr-x  1 root root 10565 Jul  6 16:30 mysql56.server
lrwxrwxrwx  1 root root    14 Jul  6 16:30 mysql.server -> mysql56.server
```

升级过程：

```bash
# 停止 MySQL 5.6 服务
~ /etc/init.d/mysql.server stop

# 备份数据目录
~ tar -zcvf /tmp/mysql.data.tar.gz /data/mysql

# 安装 MySQL-5.7
$> cd /usr/local
$> tar zxvf mysql-5.7.44-linux-glibc2.12-x86_64.tar.gz
$> ln -s mysql-5.7.44-linux-glibc2.12-x86_64 mysql57
$> unlink mysql
$> ln -s mysql57 mysql
$> cd mysql
$> chown -R root:mysql .
$> cp support-files/mysql.server /etc/init.d/mysql57.server
$> cd /etc/init.d
$> unlink mysql.server
$> ln -s mysql57.server mysql.server

# 启动服务
~ /etc/init.d/mysql.server start

# 更新元数据表
# -s, --upgrade-system-tables
# Only upgrade the system tables, do not try to upgrade the data.
# 只更新系统表，不更新数据表
~ mysql_upgrade -s
```



原地升级的优缺点：

- 缺点：需要停止服务，但是生产环境一般是高可用集群，可以先升级备机，业务切换到备机后再升级主机
- 优点：快速

能不能跨版本升级，比如从5.1直接升级到5.7？

- 可以，参考博客：https://dev.mysql.com/blog-archive/upgrading-directly-from-mysql-5-0-to-5-7-using-an-in-place-upgrade/

MySQL可以降级吗？

- 可以，但是不能跨大版本降级，比如，从5.7.44降级到5.7.40，但是不能降级到5.6版本

5.6升级到5.7后还有其他事项需要做吗？

- 可以把5.7版本用于提高性能的参数增加到 /etc/my.cnf 配置文件中