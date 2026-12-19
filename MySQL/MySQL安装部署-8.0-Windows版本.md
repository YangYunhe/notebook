# 1. 安装

## 1.1. 安装

双击 MySQL 安装文件 mysql-installer-community-8.x.x.msi，出现安装类型选项。

- Developer Default：开发者默认
- Server only：只安装服务器端 
- Client only：只安装客户端
- Full：安装全部选项
- Custom：自定义安装

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112701778-4264506.png)

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112721069-112550615.png)



进入产品配置向导，配置多个安装细节，点击 Next 按钮即可。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112735706-2126992352.png)



高可靠性High Availability，采用默认选项即可。

- Standalone MySQL Server/Classic MySQL Replication：独立 MySQL 服务器/经典 MySQL 复制
- InnoDB Cluster：InnoDB集群

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112752648-66002932.png)



类型和网络 Type and Networking，采用默认选项即可。记住 MySQL 的监听端口默认是3306。 

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112806359-2129649688.png)



身份验证方法 Authentication Method，采用默认选项即可。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112821826-650725692.png)



账户和角色 Accounts and Roles。MySQL 管理员账户名称是 root，在此处指定 root 用户的密码。还可以在此处通过 Add User 按钮添加其他新账户，此处省略该操作。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112839960-966985296.png)



Windows 服务：Windows Service。

- Configure MySQL Server as a Windows Service：给 MySQL 服务器配置一个服务项。
- Windows Service Name：服务名称，采用默认名称 MySQL80 即可。
- Start the MySQL at System Startup：系统启动时开启 MySQL 服务。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112857323-1635479893.png)



Apply Configuration：点击 Execute 按钮执行开始应用这些配置项。

- Writing configuration file：写配置文件。
- Updating Windows Firewall rules：更新 Windows 防火墙规则。
- Adjusting Windows services：调整 Windows 服务。
- Initializing database：初始化数据库。
- Starting the server：启动服务器。
- Applying security setting：应用安全设置。
- Updating the Start menu link：更新开始菜单快捷方式链接。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112916561-1414795274.png)

如果配置出错，查看右侧的 log，查看对应错误信息。



执行完成后，如下图所示。单击 Finish 完成安装，进入产品配置环节。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112934813-2127914446.png)



产品配置 Product Configuration 到此结束：点击Next 按钮。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219112950896-554567242.png)



安装完成 Installation Complete。点击 Finish 按钮完成安装。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113003800-642553592.png)

## 1.2. 检查

检查 MySQL 的安装结果：

安装了 Windows Service：MySQL80，并且已经启动。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113022931-23084488.png)



安装了 MySQL 软件。安装位置为：C:\Program Files\MySQL（目录下存储的是 MySQL 软件的内容）

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113036584-1391881244.png)



安装了 MySQL 数据文件夹，用来存放 MySQL 基础数据和以后新增的数据（这个目录下的内容才是真正的 MySQL 数据库中的数据）。安装位置为 C:\ProgramData\MySQL\MySQL Server 8.0。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113053157-1906791661.png)

ProgramData 文件夹可能是隐藏的，显示出来即可。



在 MySQL 数据文件夹中有 MySQL 的配置文件：my.ini。它是 MySQL 数据库中使用的配置文件，修改这个文件可以达到更新配置的目的。以下几个配置项需要特别理解。

```properties
# 监听端口是3306
port=3306
# 软件安装位置
basedir="C:/Program Files/MySQL/MySQL Server 8.0/"
# 数据文件夹位置
datadir=C:/ProgramData/MySQL/MySQL Server 8.0/Data
# 默认验证插件
default_authentication_plugin=caching_sha2_password
# 默认存储引擎
default-storage-engine=INNODB
```

## 1.3. 登录

1. 登录

访问 MySQL 服务器对应的命令：mysql.exe，位置：C:\Program Files\MySQL\MySQL Server 8.0\bin

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113112195-738558875.png)

mysql.exe 需要带参数执行，所以直接在图形界面下执行该命令会自动结束。

打开控制命令台：win+r

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113152099-476846171.png)

执行 mysql.exe 命令的时候出现错误：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113205849-2000474662.png)

需要配置环境变量 path：

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113218450-948090117.png)

注意：控制命令台必须重启才会生效。

登录的命令：mysql  -hlocalhost -uroot –p

- mysql：bin 目录下的文件 mysql.exe。mysql 是 MySQL 的命令行工具，是一个客户端软件，可以对任何主机的 mysql 服务（即后台运行的 mysqld ）发起连接。
- -h：host 主机名。后面跟要访问的数据库服务器的地址；如果是登录本机，可以省略；
- -u：user 用户名。后面跟登录数据库的用户名，第一次安装后以 root 用户来登录，是 MySQL 的管理员用户；
- -p:   password 密码。一般不直接输入，而是回车后以保密方式输入。

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113232419-2072097065.png)



2. 访问数据库

显示 MySQL 中的数据库列表：show databases;

默认有四个自带的数据库，每个数据库中可以有多个数据库表、视图等对象。

切换当前数据库的命令：use mysql;

- MySQL 下可以有多个数据库，如果要访问哪个数据库，需要将其置为当前数据库。
- 该命令的作用就是将数据库 mysql（默认提供的四个数据库之一的名字）置为当前数据库。

显示当前数据库的所有数据库表：show tables;



MySQL 层次：不同项目对应不同的数据库组成 - 每个数据库中有很多表 - 每个表中有很多数据

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113247243-769477129.png)

3. 退出数据库

退出数据库可以使用 quit 或者 exit 命令完成，也可以用 \q; 完成退出操作

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113303064-1187353594.png)

# 2. 卸载

1. 停止 MySQL 服务：在命令行模式下执行 net stop mysql 或者在 Windows 服务窗口下停止服务

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113314279-1573240223.png)



2. 在控制面板中删除 MySQL 软件

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261219113328346-2142821408.png)

3. 删除软件文件夹：直接删除安装文件夹 C:\Program Files\MySQL，其实此时该文件夹已经被删除或者剩下一个空文件夹。



4. 删除数据文件夹：直接删除文件夹 C:\ProgramData\MySQL。此步不要忘记，否则会影响 MySQL 的再次安装。

- ProgramData 文件夹可能是隐藏的，显示出来即可
- MySQL 文件下的内容才是真正的 MySQL 中数据



5. 删除 path 环境变量中关于 MySQL 安装路径的配置 