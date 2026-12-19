# 1. 卸载系统自带的 MySQL

```bash
# 查询系统自带的MySQL
[root@mysql01 ~]# rpm -qa | grep -i mysql
[root@mysql01 ~]# rpm -qa | grep mariadb
mariadb-libs-5.5.60-1.el7_5.x86_64

# 卸载查询到的旧应用，以下两条命令使用其中的一条就可以
[root@mysql01 ~]# rpm -e --nodeps mariadb-libs-5.5.60-1.el7_5.x86_64
[root@mysql01 ~]# yum remove -y mariadb-libs-5.5.60-1.el7_5.x86_64

# 删除旧应用使用过的目录和配置文件
[root@mysql01 ~]# rm -rf /usr/lib/mysql /usr/include/mysql /etc/my.cnf /var/lib/mysql
```



安装依赖的软件：

```bash
yum install libaio -y
```

# 2. 使用 YUM 安装 MySQL

 使用 yum 安装，如果不做任何配置，那么安装的 MySQL 版本会很低，按照以下方式来安装 MySQL-5.7 的最新版：  

```bash
[root@mysql01 ~]# yum -y localinstall https://dev.mysql.com/get/mysql57-community-release-el7-8.noarch.rpm
[root@mysql01 ~]# yum -y install mysql-community-server --nogpgcheck
```



数据库设置：

```sql
-- MySQL-5.7 有复杂的密码校验，如果想设置简单密码，需要执行以下语句
set global validate_password_policy=0; 
set global validate_password_mixed_case_count=0; 
set global validate_password_number_count=3; 
set global validate_password_special_char_count=0; 
set global validate_password_length=3;

# 使用 root 用户登陆系统，执行此 SQL 就是修改 root 用户密码
mysql> SET PASSWORD = '123456';

# 允许远程连接
mysql> USE mysql;
mysql> GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' IDENTIFIED BY '123456' WITH GRANT OPTION;
mysql> select user, host from user;
+---------------+-----------+
| user          | host      |
+---------------+-----------+
| root          | %         |
| mysql.session | localhost |
| mysql.sys     | localhost |
| root          | localhost |
+---------------+-----------+
  
# 删除多余用户，同一个 user 只留 host=% 的记录即可
mysql> drop user 'root'@'localhost';
  
mysql> select user, host from user;
+---------------+-----------+
| user          | host      |
+---------------+-----------+
| root          | %         |
| mysql.session | localhost |
| mysql.sys     | localhost |
+---------------+-----------+
  
mysql> FLUSH PRIVILEGES;
```

# 3. 卸载 MySQL

如果要卸载的话，执行以下操作：

```bash
[root@mysql01 ~]# systemctl stop mysqld

[root@mysql01 ~]# rpm -qa | grep mysql
mysql-community-libs-5.7.30-1.el7.x86_64
mysql57-community-release-el7-8.noarch
mysql-community-common-5.7.30-1.el7.x86_64
mysql-community-client-5.7.30-1.el7.x86_64
mysql-community-server-5.7.30-1.el7.x86_64

[root@mysql01 ~]# rpm -e --nodeps mysql-community-libs-5.7.30-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql57-community-release-el7-8.noarch
[root@mysql01 ~]# rpm -e --nodeps mysql-community-common-5.7.30-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql-community-client-5.7.30-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql-community-server-5.7.30-1.el7.x86_64
[root@mysql01 ~]# rm -rf /etc/my.*
[root@mysql01 ~]# rm -rf /var/lib/mysql
[root@mysql01 ~]# rm -rf /var/log/mysqld.log
[root@mysql01 ~]# rm -rf /var/run/mysqld
[root@mysql01 ~]# userdel -r mysql
```