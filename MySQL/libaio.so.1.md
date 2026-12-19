# 保留现场

使用二进制压缩包安装MySQL-5.7，初始化报错：

```bash 
mysqld --initialize-insecure --basedir=/opt/mysql --datadir=/data/mysql

mysqld: error while loading shared libraries: libaio.so.1: cannot open shared object file: No such file or directory
```


## 探究原因

系统缺少 libaio 包&#x20;

## 解决方法

```bash 
yum install libaio -y
```
