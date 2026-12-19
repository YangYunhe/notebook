# 1.  卸载系统自带的MySQL

```bash
~ sudo rpm -qa | grep -i -E mysql\|mariadb | xargs -n1 sudo rpm -e --nodeps
~ sudo rm -rf /usr/lib/mysql /usr/include/mysql /etc/my.cnf /var/lib/mysql
```



# 2. yum 安装 MySQL-8.x 最新版

```bash
~ sudo yum localinstall -y https://repo.mysql.com//mysql80-community-release-el7-7.noarch.rpm
~ sudo yum install -y mysql-community-server --nogpgcheck
```



# 3. 启动 MySQL 服务

```bash
# 启动 MySQL 服务并设置服务开机自启
~ sudo systemctl enable mysqld --now
# 查看MySQL服务状态
~ sudo systemctl status mysqld
```



# 4. 登陆 MySQL

```bash
# 查看临时密码
~ sudo grep 'temporary password' /var/log/mysqld.log
2020-04-28T11:25:22.879776Z 1 [Note] A temporary password is generated for root@localhost: 80)?wcoS(mrB

~ mysql -uroot -p'80)?wcoS(mrB'

mysql>
```



# 5. MySQL 用户权限修改

```bash
# 必须先修改 root 密码才能执行 SQL 语句
# 第一次修改，修改一个复杂的密码，否则密码强度校验通不过，会报错
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'P@!adH9ZG@2L';

# 查看密码强度规则
mysql> SHOW VARIABLES LIKE 'validate_password%';
+--------------------------------------+--------+
| Variable_name                        | Value  |
+--------------------------------------+--------+
| validate_password.check_user_name    | ON     |
| validate_password.dictionary_file    |        |
| validate_password.length             | 8      |
| validate_password.mixed_case_count   | 1      |
| validate_password.number_count       | 1      |
| validate_password.policy             | MEDIUM |
| validate_password.special_char_count | 1      |
+--------------------------------------+--------+

# validate_password.length=8 密码的长度不能小于8
# validate_password.mixed_case_count=1 密码中必须至少包含一对大小写字母
# validate_password.number_count=1 密码中必须包含至少一个数字
# validate_password.special_char_count=1 密码中必须包含一个特殊字符
# validate_password.policy 密码的验证等级 LOW: 只验证长度 MEDIUM: 验证长度、数字、大小写字母、特殊字符 STRONG: 验证长度、数字、大小写字母、字典文件

# 降低密码强度
SET GLOBAL validate_password.policy=LOW;
SET GLOBAL validate_password.length=3;

# 第二次修改 root 密码，可以修改为一个简单的密码
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '123456';

# 设置允许客户端使用 root 用户远程连接
UPDATE mysql.user SET host = '%' WHERE user = 'root';

# 确认
SELECT user, host FROM mysql.user;
+------------------+-----------+
| user             | host      |
+------------------+-----------+
| root             | %         |
| mysql.infoschema | localhost |
| mysql.session    | localhost |
| mysql.sys        | localhost |
+------------------+-----------+

# 刷新权限
mysql> FLUSH PRIVILEGES;
```



# 6. 修改 MySQL 字符集编码

修改`/etc/my.cnf`文件，添加配置

```properties
[client]
default-character-set=utf8mb4
# 这里配置用户名密码后，在 shell 命令行只需要执行 mysql 命令就可以登录 mysql，不再需要加 -u 和 -p 参数
user=root
password=123456

[mysql]
default-character-set=utf8mb4

[mysqld]
character_set_server=utf8mb4
character-set-client-handshake=FALSE
collation-server = utf8mb4_unicode_ci
```



重启 MySQL 服务

```bash
systemctl restart mysqld

# 登录 MySQL 验证
SHOW VARIABLES LIKE 'character%';
+--------------------------+--------------------------------+
| Variable_name            | Value                          |
+--------------------------+--------------------------------+
| character_set_client     | utf8mb4                        |
| character_set_connection | utf8mb4                        |
| character_set_database   | utf8mb4                        |
| character_set_filesystem | binary                         |
| character_set_results    | utf8mb4                        |
| character_set_server     | utf8mb4                        |
| character_set_system     | utf8mb3                        |
| character_sets_dir       | /usr/share/mysql-8.0/charsets/ |
+--------------------------+--------------------------------+
```