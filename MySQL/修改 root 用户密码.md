# 修改 root 用户密码

- 为root用户设置密码，刚安装完MySQL时是没有密码的，此时可以使用下面的命令为MySQL设置密码

```bash 
# 单实例
mysqladmin -uroot password '123456'
# 多实例
mysqladmin -uroot password '123456' -S /var/lib/mysql/3307/mysql.sock
```


- 修改root密码，方法一

```bash 
# 单实例
mysqladmin -uroot -p'123456' password '654321'
# 多实例
mysqladmin -uroot -p'123456' password '654321' -S /var/lib/mysql/3307/mysql.sock
```


- 修改root密码，方法二

```sql 
# 先登录到MySQL命令行中，直接修改登录用户的密码
mysql> SET PASSWORD = '654321';
```


缺点：只能修改当前已经登录用户的密码。

- 修改root密码，方法三

```sql 
# 登t录到MySQL命令行中
mysql> ALTER USER root@'localhost' IDENTIFIED BY 'password';
```


- 单实例忘记root密码怎么办？

```bash 
# 1.关闭数据库服务
[root@mysql57 ~]# /etc/init.d/mysqld stop

# 2.启动数据库到维护模式
[root@mysql57 ~]# mysqld_safe --skip-grant-tables --skip-networking &

# 3.登录MySQL，无需密码
[root@mysql57 ~]# mysql

# 4.使用方法三（只能使用方法三）修改密码
# 注意：先刷新权限，否则会报错：ERROR 1290 (HY000): The MySQL server is running with the --skip-grant-tables option so it cannot execute this statement
mysql> FLUSH PRIVILEGES;
mysql> ALTER USER root@'localhost' IDENTIFIED BY 'password';

# 5.重启数据库
```


- 多实例忘记root密码怎么办？

```bash 
# 1.关闭多实例3307 MySQL服务。
# 使用killall mysqld 或者 kill pid（需要使用ps查到pid的值）的方式关闭指定实例3307的数据库
# 对于多实例MySQL，使用mysqladmin的方式进行关闭是需要密码才行，所以这里只能使用kill来关闭

# 2.mysqld_safe --defaults-file=/etc/mysql/3307/my.cnf --skip-grant-tables --skip-networking &

# 3.mysql -S /var/lib/mysql/3307/mysql.sock

# 4.FLUSH PRIVILEGES; ALTER USER root@'localhost' IDENTIFIED BY 'password';

# 5.重启3307实例

```


- 将root超级用户替换为其他用户

```bash 
# 1.使用root用户登录

# 2.删除所有用户
mysql> delete from mysql.user;

# 3.创建所有用户赋予全部权限
mysql> GRANT ALL PRIVILEGES ON *.* TO 'admin'@'%' IDENTIFIED BY '123456' WITH GRANT OPTION;

# 4.刷新权限
mysql> FLUSH PRIVILEGES;
```
