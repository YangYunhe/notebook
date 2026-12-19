**与MySQL的近距离接触**

**启动与停止MySQL服务的两种方式：**

1.计算机-管理-服务和应用程序-服务-MySQL57-右键点击重新启动或启动

2.cmd中输入：net start(stop) mysql

**登录与退出MySQL**

1.登陆

mysql -V 输出版本信息并退出

​	   -D 打开指定数据库

​	   -h 服务器名称

​	   -p 密码

​	   -P 端口号

​	   -u 用户名

mysql -uroot -proot (-P3306) (-h127.0.0.1)

在没有修改mysql的默认端口号的情况下可以省略-P3306

确实是在本地连接的情况下可以省略-h127.0.0.1

如果不想直接输入密码可以只写-p，接下来系统会提醒输入密码

2.退出

exit;quit;\q;三种方式

**修改mysql提示符(就是MySQL>_)**

1.连接客户端时通过参数来指定

mysql -uroot -proot --prompt \h 提示符变为localhost

2.连接上客户端后，通过prompt命令实现

prompt \h(服务器名称) \D(完整的日期) \d(当前数据库) \u(当前用户)

**mysql常用命令**

显示当前服务器版本 SELECT VERSION();

显示当前日期时间 SELECT NOW();

显示当前用户 SELECT USER();

**mysql语句的规范**

关键字与函数名称全部大写

数据库名称、表名称、字段名称全部小写

SQL语句必须以分号结尾

**操作数据库**

CREATE {DATABASE | SCHEMA} [IF NOT EXISTS] db_name 

[DEFAULT] CHARACTER SET [=] character_name;

CREATE DATABASE yyh;创建数据库yyh

CREATE DATABASE IF NOT EXISTS yyh_2 CHARACTER SET gbk; 创建数据库yyh_2并设置字符集为gbk

ALTER DATABASE yyh_2 CHARACTER SET utf8;把yyh_2数据库的字符集修改为utf-8

SHOW DATABASES;查看数据库

SHOW WARNINGS;查看错误信息

SHOW CREATE DATABASE yyh;查看数据库yyh的信息

DROP DATABASE t;

**数据类型**

整型:TINYINT(1B)、SMALLINT(2B)、MEDIUMINT(3B)、INT(4B)、BIGINT(8B)

浮点型:FLOAT[(M,D)] M:数字总位数 D:小数点后面的位数，如果不写M和D会根据硬件允许的限制来保存值、DOUBLE[(M,D)]

日期时间型:

YEAR(1970-2069)

TIME(-8385959 -- 8385959)

DATE(1000-01-01 -- 9999-12-31)

DATETIME(1000-01-01 00:00:00 -- 9999-12-31 23:59:59)

TIMESTAMP(1970-01-01 -- 2037)

字符型

CHAR(M)(M个字节，0<=M<=255 定长类型)

VARCHAR(M)(L+1个字节,L<=M且0<=M<=65535)

TINYTEXT (L+1个字节,L<2^8)

TEXT(L+2个字节,L<2^16)

MEDIUMTEXT (L+3个字节,L<2^24)

LONGTEXT (L+4个字节,L<2^32)

ENUM('value1','value2',...)(一或两个字节，取决于枚举值的个数，最多65535个值)

SET('value1','value1',...)(1、2、3、4或者8个字节，取决于SET成员的数目，最多64个成员)

**操作表**

CREATE DATABASE yyh;

USE yyh;

SELECT DATABASE();显示当前使用的数据库

CREATE TABLE yyh_1(

​	username VARCHAR(20),

​	age TINYINT UNSIGNED,

​	salary FLOAT(8,2) UNSIGNED

);

SHOW TABLES;

SHOW TABLES FROM mysql;

SHOW COLUMNS FROM yyh_1;

INSERT INTO yyh_1 VALUES('Tom',25,7863.25); 如果省略列名，则需要为全部字段赋值

INSERT INTO yyh_1 (username,salary) VALUES ('John',4000.45);

SELECT * FROM yyh_1;

CREATE TABLE yyh_2(

​	username VARCHAR(20) NOT NULL,

​	age TINYINT UNSIGNED

);

CREATE TABLE yyh_3(

​	id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

​	username VARCHAR(20) NOT NULL

);	

INSERT INTO yyh_3(username) VALUES('Tom');

INSERT INTO yyh_3(username) VALUES('Jerry');

INSERT INTO yyh_3(username) VALUES('Bob');

CREATE TABLE yyh_4(

​	id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

​	username VARCHAR(20) NOT NULL UNIQUE KEY,

​	age TINYINT UNSIGNED

);

CREATE TABLE yyh_5(

​	id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

​	username VARCHAR(20) NOT NULL UNIQUE KEY,

​	sex ENUM('1','2','3') DEFAULT '3'

);	

**外键约束**

CREATE TABLE provinces(

​	id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	pname VARCHAR(20) NOT NULL

);

SHOW CREATE TABLE provinces ; 查看建表的详细信息

​	

CREATE TABLE users(

​	id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	username VARCHAR(20) NOT NULL,

​	pid SMALLINT UNSIGNED,

​	FOREIGN KEY (pid) REFERENCES provinces(id)

);

SHOW INDEXES FROM provinces\G; 查看provinces表的索引

​	

CREATE TABLE users1(

​	id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	username VARCHAR(20) NOT NULL,

​	pid SMALLINT UNSIGNED,

​	FOREIGN KEY (pid) REFERENCES provinces(id) ON DELETE CASCADE

);

从父表中删除或更新参照列的值时自动删除或更新子表中匹配的行

ON DELETE SET NULL:从父表中删除或更新参照列的值时把子表对应的行的外键字段设置为NULL

但是前提时外键字段所在的行没有指定NOT NULL

ON DELETE RESTRICT：父表改动时子表不改动

ON DELETE NO ACTION:标准SQL的关键字，在MySQL中于RESTRICT相同

**修改表**

增加列

ALTER TABLE users1 ADD age TINYINT UNSIGNED NOT NULL DEFAULT 10;

ALTER TABLE users1 ADD password VARCHAR(20) NOT NULL AFTER username;

ALTER TABLE users1 ADD truename VARCHAR(20) NOT NULL FIRST;

增加多列

ALTER TABLE users1 ADD (birthday DATE NOT NULL,salary FLOAT(7,2) UNSIGNED NOT NULL);

删除列

ALTER TABLE users1 DROP truename;

删除多列

ALTER TABLE users1 DROP birthday,DROP salary;

组合使用

ALTER TABLE users1 DROP birthday,ADD age TINYINT UNSIGNED NOT NULL DEFAULT 10;

添加约束

CREATE TABLE users2(

​	username VARCHAR(20) NOT NULL,

​	pid SMALLINT UNSIGNED

);

ALTER TABLE users2 ADD id SMALLINT UNSIGNED;

ALTER TABLE users2 ADD CONSTRAINT PK_users2_id PRIMARY KEY (id);

ALTER TABLE users2 ADD UNIQUE (username);

ALTER TABLE users2 ADD FOREIGN KEY (pid) REFERENCES provinces(id);

ALTER TABLE users2 ADD age TINYINT UNSIGNED NOT NULL;

ALTER TABLE users2 ALTER age SET DEFAULT 20;

ALTER TABLE users2 ALTER age DROP DEFAULT;

ALTER TABLE users2 DROP PRIMARY KEY;

SHOW INDEXES FROM users2\G;

ALTER TABLE users2 DROP INDEX username; 删除索引，即删除唯一约束，索引名字可以用上一条命令获得;

ALTER TABLE users2 DROP KEY pid;

SHOW CREATE TABLE users2; 可以获得外键约束的名称

ALTER TABLE users2 DROP FOREIGN KEY users2_ibfk_1;

修改列定义

ALTER TABLE users2 MODIFY id SMALLINT UNSIGNED NOT NULL FIRST;

ALTER TABLE users2 MODIFY id TINYINT UNSIGNED NOT NULL FIRST;

ALTER TABLE users2 CHANGE pid p_id TINYINT UNSIGNED NOT NULL;

修改表名称

ALTER TABLE users2 RENAME users3;

RENAME TABLE users3 TO users2;

**记录的操作**

CREATE TABLE users_4(

​	id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	username VARCHAR(20) NOT NULL,

​	password VARCHAR(32) NOT NULL,

​	age TINYINT UNSIGNED NOT NULL DEFAULT 10,

​	sex BOOLEAN

);

ALTER TABLE users_4 RENAME users4;

INSERT INTO users4 VALUES(NULL,'Tom','123',25,1);

INSERT INTO users4 VALUES(NULL,'Tom','123',7*3-5,1);

INSERT INTO users4 VALUES(DEFAULT,'Green','kjl2',DEFAULT,1);

INSERT INTO users4 VALUES(NULL,'White','jgjg',78,1),(DEFAULT,'Red',md5('ljl232'),DEFAULT,1);

INSERT INTO users4 SET username = 'Ben',password = '456'; 这种方法可以使用子查询，但是只能插入一条记录

**单表更新**

UPDATE users4 SET age = age + 5;

UPDATE users4 SET age = age - id,sex = 0;

UPDATE users4 SET age = age + 5 WHERE id % 2 = 0;

删除记录(单表)

DELETE FROM users4 WHERE id = 6;

SELECT id,username FROM users4;

SELECT username,id FROM users4;

SELECT users4.id,users4.username FROM users4;

SELECT id AS uid,username AS uname FROM users4; 强烈建议加AS关键字

SELECT id username FROM users4;

​	

SELECT username FROM users4 GROUP BY age;

SELECT username FROM users4 GROUP BY 1;

​	

SELECT username,age FROM users4 GROUP BY age HAVING age > 25 ORDER BY username;

SELECT * FROM users4 limit 2;

SELECT * FROM users4 limit 2,2; 记录从0开始计算

SELECT * FROM users4 ORDER BY id DESC limit 2,2;

​	

INSERT INTO test (username) SELECT username FROM users4 WHERE age >= 30;

​	

**子查询与连接**

CREATE TABLE tdb_goods(

​	goods_id SMALLINT(5) UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,

​	goods_name VARCHAR(20) NOT NULL,

​	goods_cate VARCHAR(20) NOT NULL,

​	brand_name VARCHAR(20) NOT NULL,

​	goods_price DECIMAL(7,3) UNSIGNED NOT NULL,

​	is_show TINYINT(1) NOT NULL DEFAULT 1,

​	is_saleoff TINYINT(1) NOT NULL

);

ALTER TABLE tdb_goods MODIFY goodS_name VARCHAR(40) NOT NULL;

INSERT INTO tdb_goods values(NULL,'商务双肩背包','笔记本配件','美洲野牛',158.99,1,0);

INSERT INTO tdb_goods values(NULL,'GTX960显卡','笔记本配件','外星人',4639.00,1,0);

INSERT INTO tdb_goods values(NULL,'休闲牛仔裤','服饰','美特斯邦威',169.78,1,0);

INSERT INTO tdb_goods values(NULL,'白领必备西服','服饰','柒牌',1200.56,1,0);

INSERT INTO tdb_goods values(NULL,'可爱女人短裤','服饰','以纯',128.99,1,0);

INSERT INTO tdb_goods values(NULL,'电源适配器','笔记本配件','惠普',232.21,1,0);

INSERT INTO tdb_goods values(NULL,'牧马人鼠标','笔记本配件','牧马人',198.55,1,0);

INSERT INTO tdb_goods values(NULL,'血手幽灵鼠标','笔记本配件','达尔优',288.88,1,0);

INSERT INTO tdb_goods values(NULL,'达尔优机械键盘','笔记本配件','达尔优',399.00,1,0);

INSERT INTO tdb_goods values(NULL,'Ducky魔力鸭机械键盘','笔记本配件','魔力鸭',500.00,1,0);

INSERT INTO tdb_goods values(NULL,'雷蛇鼠标垫','笔记本配件','雷蛇',168.24,1,0);

INSERT INTO tdb_goods values(NULL,'森女长袜','服饰','森女',10.21,1,0);

INSERT INTO tdb_goods values(NULL,'森女上衣','服饰','森女',199.00,1,0);

INSERT INTO tdb_goods values(NULL,'型男潮鞋','服饰','PONY',232.21,1,0);

INSERT INTO tdb_goods values(NULL,'IT精英皮鞋','服饰','蜘蛛王',499.66,1,0);

SET NAMES gbk; 客户端以gbk编码格式显示数据，不影响真实的数据

SELECT AVG(goods_price) FROM tdb_goods;

SELECT ROUND(AVG(goods_price),2) FROM tdb_goods;

SELECT goods_id,goods_name,goods_price FROM tdb_goods WHERE goods_price > 601;

​	

SELECT goods_id,goods_name,goods_price 

FROM tdb_goods 

WHERE goods_price > (SELECT ROUND(AVG(goods_price),2) FROM tdb_goods);

​	

SELECT goods_price FROM tdb_goods WHERE goods_cate = '服饰';

SELECT * FROM tdb_goods WHERE goods_cate = '服饰';

SELECT goods_id,goods_name,goods_price 

FROM tdb_goods 

WHERE goods_price > ANY(SELECT goods_price FROM tdb_goods WHERE goods_cate = '服饰');

ANY SOME ALL

​	

SELECT goods_id,goods_name,goods_price 

FROM tdb_goods 

WHERE goods_price <> ALL(SELECT goods_price FROM tdb_goods WHERE goods_cate = '服饰');

//!= 相当于 <> 相当于 NOT IN 

SELECT goods_id,goods_name,goods_price 

FROM tdb_goods 

WHERE goods_price NOT IN(SELECT goods_price FROM tdb_goods WHERE goods_cate = '服饰');

​	

CREATE TABLE IF NOT EXISTS tdb_goods_cates(

​	cate_id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	cate_name VARCHAR(20) NOT NULL

);

SELECT goods_cate FROM tdb_goods GROUP BY goods_cate;

​	

INSERT INTO tdb_goods_cates (cate_name) 

SELECT goods_cate FROM tdb_goods GROUP BY goods_cate;

​	

UPDATE tdb_goods INNER JOIN tdb_goods_cates ON goods_cate = cate_name

SET goods_cate = cate_id;

​	

SELECT  brand_name FROM tdb_goods GROUP BY brand_name;

​		   

CREATE TABLE tdb_goods_brands(

​	brand_id SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,

​	brand_name VARCHAR(20) NOT NULL

)

SELECT brand_name FROM tdb_goods GROUP BY brand_name;

​	

UPDATE tdb_goods AS g INNER JOIN tdb_goods_brands AS b ON g.brand_name = b.brand_name

SET g.brand_name = b.brand_id;

​		   

ALTER TABLE tdb_goods 

CHANGE goods_cate cate_id SMALLINT UNSIGNED NOT NULL,

CHANGE brand_name brand_id SMALLINT UNSIGNED NOT NULL;

​		   

INSERT INTO tdb_goods values(NULL,'nike极限跑步鞋','3','16',588.23,1,0);

​		   

SELECT goods_id,goodS_name,goods_price FROM tdb_goods AS g 

INNER JOIN tdb_goods_cates AS c 

ON g.cate_id = c.cate_id;

​	

SELECT goods_id,goodS_name,goods_price FROM tdb_goods AS g 

LEFT JOIN tdb_goods_cates AS c 

ON g.cate_id = c.cate_id;

​	

SELECT goods_id,goodS_name,goods_price FROM tdb_goods AS g 

RIGHT JOIN tdb_goods_cates AS c 

ON g.cate_id = c.cate_id;

​	

SELECT goods_id,goodS_name,goods_price FROM tdb_goods AS g 

INNER JOIN tdb_goods_cates AS c ON g.cate_id = c.cate_id

INNER JOIN tdb_goods_brands AS b ON g.brand_id = b.brand_id;

​	

SELECT s.type_id,s.type_name,p.type_name FROM tdb_goods_types AS s

LEFT JOIN tdb_goods_types AS p 

ON s.parent_id = p.type_id;

​	

SELECT p.type_id,p.type_name,s.type_name FROM tdb_goods_types AS p

LEFT JOIN tdb_goods_types AS s 

ON p.parent_id = s.type_id;

​	

SELECT goods_id,goods_name FROM tdb_goods GROUP BY goods_name HAVING COUNT(goods_name) >1;

​	

DELETE t1 FROM tdb_goods AS t1 LEFT JOIN 

(SELECT goods_id,goods_name FROM tdb_goods GROUP BY goods_name HAVING COUNT(goods_name) >1) AS t2

ON t1.goods_name = t2.goods_name 

WHERE t1.goods_id > t2.goods_id;

**函数**

SELECT CONCAT('imooc','MySQL');

SELECT CONCAT('imooc','-','MySQL');

CREATE TABLE test_1(

​	firstname VARCHAR(20),

​	lastname VARCHAR(20)

);

INSERT INTO test_1 VALUES('A','B');

INSERT INTO test_1 VALUES('C','D');

INSERT INTO test_1 VALUES('tom%','123');

INSERT INTO test_1 VALUES(NULL,'11');

​	

SELECT CONCAT(firstname,lastname) AS fullname FROM test_1;

SELECT CONCAT_WS('|','A','B','C','D');

SELECT CONCAT_WS('-','imooc','MySQL','Functions');

SELECT FORMAT(125463.74,2);

SELECT LOWER('MySQL');

SELECT UPPER('mysql');

SELECT LEFT('YangYunhe',4);

SELECT RIGHT('YangYunhe',5);

SELECT UPPER(LEFT('YangYunhe',4));

SELECT LENGTH('MY  SQL');

SELECT LTRIM(' MYSQL');

SELECT LENGTH(RTRIM('MYSQL '));	

SELECT LENGTH(TRIM(' MYSQL '));	

SELECT TRIM(LEADING '?' FROM '??MYSQL??');

SELECT TRIM(TRAILING '?' FROM '??MYSQL??');

SELECT TRIM(BOTH '?' FROM '??MYSQL??');

SELECT REPLACE('??MY??SQL??','?','');	   

SELECT SUBSTRING('YangYunhe','5','3');	

SELECT 'MYSQL' LIKE 'M%';

SELECT * FROM test_1 WHERE firstname LIKE ('%o%');

SELECT * FROM test_1 WHERE firstname LIKE ('%%%');

SELECT * FROM test_1 WHERE firstname LIKE ('%\%%');

SELECT * FROM test_1 WHERE firstname LIKE ('%1%%') ESCAPE '1';

SELECT CEIL(3.01);//进一取整

SELECT FLOOR(3.99);//向下取整

SELECT 3 DIV 4;

SELECT 3 MOD 4;

SELECT POWER(3,3);

SELECT ROUND(3.652,2);

SELECT TRUNCATE(125.89,0);

SELECT 15 BETWEEN 1 AND 18;

SELECT 15 NOT BETWEEN 1 AND 18;

SELECT 10 IN (5,10,15);

SELECT 10 NOT IN (5,10,15);

SELECT NULL IS NULL;

SELECT NULL IS NOT NULL;

SELECT NOW();

SELECT CURDATE();

SELECT CURTIME();

SELECT DATE_ADD('2014-3-12',INTERVAL 365 DAY);

SELECT DATE_ADD('2014-3-12',INTERVAL 1 YEAR);

SELECT DATE_ADD('2014-3-12',INTERVAL 3 WEEK);

SELECT DATE_ADD('2014-3-12',INTERVAL -365 DAY);

SELECT DATEDIFF('2013-3-12','2014-3-12');

SELECT DATE_FORMAT('2013-3-2','%m/%d/%Y');

SELECT CONNECTION_ID();

SELECT DATABASE();

SELECT LAST_INSERT_ID();

SELECT USER();

SELECT VERSION();

SELECT AVG(id) FROM test;

SELECT COUNT(id) FROM test;

SELECT MAX(id) FROM test;

SELECT MIN(id) FROM test;

SELECT SUM(id) FROM test;

SELECT MD5(123456);

SELECT PASSWORD(123456);

**自定义函数**

SELECT DATE_FORMAT(NOW(),'%Y年%m月%d日 %H点:%i分:%s秒');

​	

CREATE FUNCTION F2() RETURNS VARCHAR(30)

RETURN DATE_FORMAT(NOW(),'%Y年%m月%d日 %H点:%i分:%s秒');

​	

CREATE FUNCTION F3(num1 SMALLINT UNSIGNED,num2 SMALLINT UNSIGNED)

RETURNS FLOAT(10,2) UNSIGNED

RETURN (num1 + num2)/2;

DELIMITER // 设定命令以//结束

​	

CREATE FUNCTION adduser(username VARCHAR(20))

RETURNS INT UNSIGNED

BEGIN 

INSERT INTO test(username) VALUES(username);

RETURN LAST_INSERT_ID();

END

//

**存储过程**

CREATE PROCEDURE sp1() SELECT VERSION();

CALL sp1;

CALL sp1();

​	

DELIMITER //

CREATE PROCEDURE removeUserById (IN p_id INT UNSIGNED)

BEGIN

DELETE FROM users WHERE id = id;

END

//

DELIMITER ;

​	

DELIMITER //

CREATE PROCEDURE removeUserAndReturnUserNums(IN p_id INT UNSIGNED,OUT userNums INT UNSIGNED)

BEGIN 

DELETE FROM users WHERE id = p_id;

SELECT COUNT(id) FROM users INTO userNums;

END

//

DELIMITER ;

CALL removeUserAndReturnUserNums(27,@nums);

SELECT @nums;

​	

DELIMITER //

CREATE PROCEDURE removeUserByAgeAndReturnInfos(

IN p_age SMALLINT UNSIGNED,

OUT delUsers SMALLINT UNSIGNED

OUT userCounts SMALLINT UNSIGNED)

BEGIN

DELETE FROM users WHERE age = p_age;

SELECT ROW_COUNT() INTO delUsers;

SELECT COUNT(id) FROM users INTO userCounts;

END

//

DELIMITER ;

CALL removeUserByAgeAndReturnInfos(20,@del,@remain);

SELECT @del,@remain ;

​	

​	

​	

​	