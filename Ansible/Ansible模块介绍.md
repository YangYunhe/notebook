# Ansible模块介绍

环境说明：虚拟机4台：Manager、ADP01、ADP02、ADP03，使用root用户，Manager可以远程免密码登陆到其他3台机器

```text 
# Manager /etc/ansible/hosts

ADP01
ADP02
ADP03

```


Ansible语法：ansible \[主机/主机组] \[-m 模块名称] \[-a 执行的动作]&#x20;

# 1. command modules

## 1.1 command - Executes a command on a remote node

命令模块是默认模块。

```bash 
# 基本用法
[root@Manager ansible]# ansible ADP01 -m command -a "hostname"
ADP01 | CHANGED | rc=0 >>
ADP01

# 扩展用法

# (1) chdir：Change into this directory before running the command.
# 默认在～目录创建
[root@Manager ansible]# ansible ADP01 -m command -a "touch ansible.txt"
# 执行命令之前切换目录
ansible ADP01 -m command -a "chdir=/tmp touch ansible.txt"

# (2) creates：A filename or(since 2.0) glob pattern. if it already exists, this step won't be run.
# 如果指定的文件存在，就不执行后面的命令
[root@Manager ansible]# ansible ADP01 -m command -a "creates=/tmp/ansible.txt touch /tmp/ansible2.txt"
ADP01 | SUCCESS | rc=0 >>
skipped, since /tmp/ansible.txt exists

# (3) removes：A filename or(since 2.0) glob pattern. if it already exists, this step will be run.
# 如果指定的文件存在，就执行后面的命令
[root@Manager ansible]# ansible ADP01 -m command -a "removes=/tmp/ansible.txt touch /tmp/ansible2.txt"
ADP01 | SUCCESS | rc=0 >>
skipped, since /tmp/ansible.txt does not exist

# (4) 必须要有的参数
# free_form
The command moudule takes a free form command to run.
There is no parameter actually named 'free form'.
# 使用command模块时，-a必须指定一个合法的命令
```


注意事项：

1. command模块指定的命令中，参数之间用空格分隔
2. command有些符号无法识别：`<`、`>`、`|`、`;`、`&`，如果一定要使用，需要使用shell模块

## 1.2 shell - Execute commands in nodes

与command用法类似，非默认模块，被称为万能模块

```bash 
# 基本用法
[root@Manager ansible]# ansible ADP01 -m shell -a "hostname"
ADP01 | CHANGED | rc=0 >>
ADP01
# 可以识别command无法识别的符号
[root@Manager ansible]# ansible ADP01 -m shell -a "echo 123 > /tmp/a.txt"
[root@Manager ansible]# ansible ADP01 -m shell -a "cat /etc/hosts | grep 3"

# 参数：chdir、creates、removes与command用法相同

```


## 1.3 script - Run a local scription on a remote node after transferring it

```bash 
# 要执行的脚本在管理机器本地
[root@Manager ~]# ansible ADP01 -m script -a "~/echo.sh"
ADP01 | CHANGED => {
    "changed": true, 
    "rc": 0, 
    "stderr": "Shared connection to adp01 closed.\r\n", 
    "stderr_lines": [
        "Shared connection to adp01 closed."
    ], 
    "stdout": "Hello World\r\n", 
    "stdout_lines": [
        "Hello World"
    ]
}

# 参数：chdir、creates、removes与command用法相同
```


# 2. files modules

## 2.1 copy - Copies files to remote locations

```bash 
# 基本用法
[root@Manager ~]# ansible ADP01 -m copy -a "src=/etc/hosts dest=/root/"
# 补充说明
# 1.绿色信息：查看被控主机信息，未对被控主机做改动
# 2.橙色信息：对被控主机做了修改
# 3.红色信息：命令执行出错了
# 4.粉色信息：忠告信息
# 5.蓝色信息：显示ansible命令执行的过程
ADP01 | CHANGED => { # 对哪台主机进行操作
    "changed": true, # 是否对主机信息进行改变
    "checksum": "c40c4a0949f014e5a2975d3dbbf8b580edc14ab6", # 生成一个文件校验码=MD5数值
    "dest": "/root/hosts", # 目标路径信息
    "gid": 0, # 复制后文件gid信息
    "group": "root", # 复制后文件属组信息
    "md5sum": "73c14237b9e0a424b72f8c13afa33740", # 生成一个文件校验码=MD5数值
    "mode": "0644", # 复制后文件权限信息
    "owner": "root", # 复制后属主信息
    "size": 247, # 文件大小
    "src": "/root/.ansible/tmp/ansible-tmp-1637259380.7-116140553274502/source", # 先将目标文件复制到管理机的一个临时目录中再拷贝到受控主机
    "state": "file", # 文件类型
    "uid": 0 # 复制后文件uid信息
}

# 扩展用法
# 1.复制文件后修改属组和属组
[root@Manager ~]# ansible ADP01 -m copy -a "src=/etc/hostname dest=/root/ owner=yangyunhe group=yangyunhe"
# 2.复制文件后修改权限
[root@Manager ~]# ansible ADP01 -m copy -a "src=/etc/hostname dest=/root/ mode=666"
# 3.在将文件复制到被控主机之前，在被控主机备份一下旧文件
[root@Manager ~]# ansible ADP01 -m copy -a "src=/etc/hostname dest=/root/ backup=yes"
[root@ADP01 ~]# ll
-rw-rw-rw-  1 root root    9 Nov 18 18:41 hostname
-rw-rw-rw-  1 root root    8 Nov 18 18:34 hostname.1933.2021-11-18@18:41:12~
# 4.直接在受控主机创建一个文件并写入信息
[root@Manager ~]# ansible ADP01 -m copy -a "dest=/root/a.txt content='hello world'"
# 5.在受控主机的文件系统中复制文件
[root@Manager tmp]# ansible ADP01 -m copy -a "src=/tmp/b.txt dest=/root/ remote_src=yes"
# 6.复制目录以及目录下的全部文件和目录，src指定的目录最后没有斜线
[root@Manager ~]# ansible ADP01 -m copy -a "src=/tmp dest=/root/"
# 7.复制目录下的全部文件和目录，src指定的目录最后有斜线
[root@Manager ~]# ansible ADP01 -m copy -a "src=/tmp/ dest=/root/"
# 8.复制目录以及目录下的全部文件和目录，并重新给这些目录设置权限，使用mode是给文件设置权限值
[root@Manager ~]# ansible ADP01 -m copy -a "src=/tmp dest=/root/ directory_mode=777"
# 9.复制目录时是否保持正确的链接关系，设置local_follow=no会保证正确的链接关系
[root@Manager ~]# ansible ADP01 -m copy -a "src=/root/tmp dest=/root/ local_follow=no"

```


## 2.2 file - Sets attributes of files

```bash 
# 基本用法，设置文件属性
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/a.txt owner=yangyunhe group=yangyunhe mode=666"

# 扩展用法
# 1.创建文件
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/b.txt state=touch"
# 2.创建目录，支持创建多级目录
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/dir1/dir2 state=directory"
# 3.创建硬链接，硬链接inode相同
[root@Manager ~]# ansible ADP01 -m file -a "src=/root/a.txt dest=/root/a.txt.hard state=hard"
[root@ADP01 ~]# ll -i
135669918 -rw-rw-rw-  2 yangyunhe yangyunhe    0 Nov 18 19:24 a.txt
135669918 -rw-rw-rw-  2 yangyunhe yangyunhe    0 Nov 18 19:24 a.txt.hard
# 4.创建软链接
[root@Manager ~]# ansible ADP01 -m file -a "src=/root/a.txt dest=/root/a.txt.link state=link"
[root@ADP01 ~]# ll -i
-rw-rw-rw-  2 yangyunhe yangyunhe    0 Nov 18 19:24 a.txt
lrwxrwxrwx  1 root      root        11 Nov 18 19:31 a.txt.link -> /root/a.txt
# 5.检测要创建的文件是否存在，目标文件不存在会报错，目标文件存在则什么也不做
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/a.txt state=file"
# 6.删除文件，也可以删除目录
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/a.txt state=absent"
# 7.设置目录及其子目录和子文件的属性
[root@Manager ~]# ansible ADP01 -m file -a "dest=/root/tmp mode=777 recurse=yes"

```


从以下内容开始，环境变为3台虚拟机，node-01、node-02、node-03，node-01中安装了ansible，主机清单中配置了这3个主机名

## 2.3 fetch - Fetch files from remote nodes

```bash 
# 将node-02的/tmp/a.txt文件拉取到node-01的/tmp目录下
[root@node-01 ~]# ansible node-02 -m fetch -a "src=/tmp/a.txt dest=/tmp"
node-02 | CHANGED => {
    "changed": true, 
    "checksum": "da39a3ee5e6b4b0d3255bfef95601890afd80709", 
    "dest": "/tmp/node-02/tmp/a.txt", 
    "md5sum": "d41d8cd98f00b204e9800998ecf8427e", 
    "remote_checksum": "da39a3ee5e6b4b0d3255bfef95601890afd80709", 
    "remote_md5sum": null
}

# 注意，node-01上的a.txt文件的路径为：/tmp/node-02/tmp/a.txt
# 这是因为，要区别是从哪个主机上拉过来的文件
```


# 3. packaging modules

## 3.1 yum – Manages packages with the yum package manager

```bash 
# 安装
[root@node-01 ~]# ansible node-02 -m yum -a "name=unzip state=installed"
[root@node-02 ~]# rpm -qa | grep unzip
unzip-6.0-24.el7_9.aarch64
# 卸载
[root@node-01 ~]# ansible node-02 -m yum -a "name=unzip state=absent"
[root@node-02 ~]# unzip
-bash: unzip: command not found

```


state：

- absent/removed 卸载软件
- installed/present/latest 安装软件

# 4. system modules

## 4.1 service – Manage services

```bash 
[root@node-02 ~]# systemctl status chronyd.service 
● chronyd.service - NTP client/server
   Loaded: loaded (/usr/lib/systemd/system/chronyd.service; enabled; vendor preset: enabled)
   Active: active (running) since Tue 2022-06-28 22:38:35 CST; 11h ago
   
[root@node-01 ~]# ansible node-02 -m service -a "name=chronyd state=stopped enabled=no"

[root@node-02 ~]# systemctl status chronyd.service 
● chronyd.service - NTP client/server
   Loaded: loaded (/usr/lib/systemd/system/chronyd.service; disabled; vendor preset: enabled)
   Active: inactive (dead)
   
[root@node-01 ~]# ansible node-02 -m service -a "name=chronyd state=started enabled=yes"

[root@node-02 ~]# systemctl status chronyd.service 
● chronyd.service - NTP client/server
   Loaded: loaded (/usr/lib/systemd/system/chronyd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2022-06-29 10:16:35 CST; 7h ago

```


state：

- reloaded
- restarted
- started
- stopped

enabled：设置服务是否开机自启

- yes
- no

# 3. Ansible帮助文档

```bash 
# 说明，fetch是一个模块名

# 1. 查看模块说明
~ ansible-doc -l | grep fetch
bigip_apm_policy_fetch  Exports the APM policy or APM access profile from remote nodes                    
bigip_asm_policy_fetch  Exports the asm policy from remote nodes                                          
bigip_ucs_fetch         Fetches a UCS file from remote nodes                                              
fetch                   Fetch files from remote nodes

# 2. 查看模块的用法
~ ansible-doc -s fetch

# 3. 查看模块在看剧本中怎么用
~ ansible-doc fetch

```
