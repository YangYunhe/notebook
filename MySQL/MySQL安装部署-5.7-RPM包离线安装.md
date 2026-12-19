# 1. 准备工作

下载MySQL安装包

- 官网下载地址：https://downloads.mysql.com/archives/community/
- 清华大学镜像站：https://mirrors.tuna.tsinghua.edu.cn/mysql/ 

本文使用`mysql-5.7.25-1.el7.x86_64.rpm-bundle.tar`



# 2. 卸载系统自带的 MySQL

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

# 3. 使用 rpm 包安装 MySQL



```bash
# (1) rpm 压缩包解包
[root@mysql01 ~]# tar -xvf mysql-5.7.25-1.el7.x86_64.rpm-bundle.tar

# 解包后会出现 10 个文件
mysql-community-client-5.7.25-1.el7.x86_64.rpm
mysql-community-common-5.7.25-1.el7.x86_64.rpm
mysql-community-devel-5.7.25-1.el7.x86_64.rpm
mysql-community-embedded-5.7.25-1.el7.x86_64.rpm
mysql-community-embedded-compat-5.7.25-1.el7.x86_64.rpm
mysql-community-embedded-devel-5.7.25-1.el7.x86_64.rpm
mysql-community-libs-5.7.25-1.el7.x86_64.rpm
mysql-community-libs-compat-5.7.25-1.el7.x86_64.rpm
mysql-community-server-5.7.25-1.el7.x86_64.rpm
mysql-community-test-5.7.25-1.el7.x86_64.rpm

# (2) 安装 rpm 包
# 按以下顺序安装，其余的 rpm 包可以不安装
[root@mysql01 ~]# rpm -ivh mysql-community-common-5.7.25-1.el7.x86_64.rpm
[root@mysql01 ~]# rpm -ivh mysql-community-libs-5.7.25-1.el7.x86_64.rpm
[root@mysql01 ~]# rpm -ivh mysql-community-client-5.7.25-1.el7.x86_64.rpm
[root@mysql01 ~]# rpm -ivh mysql-community-server-5.7.25-1.el7.x86_64.rpm

# (3) 启动 MySQL 服务
[root@mysql01 ~]# systemctl start mysqld

# 其他命令如下
# 设置 MySQL 开机自启动
sudo systemctl enable mysqld
# 停止 MySQL 服务
sudo systemctl stop mysqld
# 查看 MySQL 服务状态
sudo systemctl status mysqld

# (4) 登陆 MySQL
# 查看临时密码
[root@mysql01 ~]# grep 'temporary password' /var/log/mysqld.log
2020-04-28T11:25:22.879776Z 1 [Note] A temporary password is generated for root@localhost: 80)?wcoS(mrB

[root@mysql01 ~]# mysql -uroot -p'80)?wcoS(mrB'
mysql: [Warning] Using a password on the command line interface can be insecure.
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 2
Server version: 5.7.25

Copyright (c) 2000, 2019, Oracle and/or its affiliates. All rights reserved.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql>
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

## 

# 4. 卸载 MySQL

如果要卸载的话，执行以下操作：

```bash
[root@mysql01 ~]# systemctl stop mysqld
[root@mysql01 ~]# rpm -e --nodeps mysql-community-server-5.7.25-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql-community-libs-5.7.25-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql-community-client-5.7.25-1.el7.x86_64
[root@mysql01 ~]# rpm -e --nodeps mysql-community-common-5.7.25-1.el7.x86_64
[root@mysql01 ~]# rm -rf /etc/my.*
[root@mysql01 ~]# rm -rf /var/lib/mysql
[root@mysql01 ~]# rm -rf /var/log/mysqld.log
[root@mysql01 ~]# rm -rf /var/run/mysqld
[root@mysql01 ~]# userdel -r mysql
```