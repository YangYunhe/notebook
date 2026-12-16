# Ansible安装部署和入门案例

# 1. yum安装

```bash 
yum install ansible -y

```


# 2.离线部署

基于CentOS7默认的python-2.7.5版本离线安装Ansible

```bash 
# 1.先使用yum安装一些依赖包
[root@Manager opt]# yum install python-devel openssl-devel gcc libffi-devel -y

# 2.安装setuptools
[root@Manager opt]# wget --no-check-certificate https://bootstrap.pypa.io/ez_setup.py
[root@Manager opt]# sudo python ez_setup.py --insecure

# 3.安装pip
# 这个先随便找了一个低版本的pip，因为我不确定python-2.7.5应该安装哪个版本的pip
[root@Manager opt]# wget https://files.pythonhosted.org/packages/ae/e8/2340d46ecadb1692a1e455f13f75e596d4eab3d11a57446f08259dee8f02/pip-10.0.1.tar.gz
[root@Manager opt]# tar -zxvf pip-10.0.1.tar.gz
[root@Manager opt]# cd pip-10.0.1
[root@Manager pip-10.0.1]# python setup.py install
# 然后升级pip
[root@Manager pip-10.0.1]# cd ../
[root@Manager opt]# pip install --upgrade pip

# 4.使用pip安装其他依赖的软件
[root@Manager opt]# pip install pycrypto
[root@Manager opt]# pip install PyYAML
[root@Manager opt]# pip install MarkupSafe
[root@Manager opt]# pip install Jinja2
[root@Manager opt]# pip install ecdsa
[root@Manager opt]# pip install simplejson
[root@Manager opt]# pip install cffi
[root@Manager opt]# pip install ipaddress
[root@Manager opt]# pip install enum34
[root@Manager opt]# pip install asn1crypto
[root@Manager opt]# pip install idna
# 这里安装2.8版本的cryptography，否则会报错：ERROR: Could not build wheels for cryptography which use PEP 517 and cannot be installed directly
[root@Manager opt]# pip install cryptography==2.8
[root@Manager opt]# pip install pyasn1
[root@Manager opt]# pip install PyNaCl
[root@Manager opt]# pip install bcrypt
[root@Manager opt]# pip install paramiko

# 5.安装ansible
[root@Manager opt]# wget https://mirrors.huaweicloud.com/ansible/ansible-2.7.9.tar.gz
[root@Manager opt]# tar -zxvf ansible-2.7.9.tar.gz
[root@Manager opt]# cd ansible-2.7.9/
[root@Manager ansible-2.7.9]# python setup.py install
...
Finished processing dependencies for ansible==2.7.9
 
# 6.准备配置文件
[root@Manager ansible-2.7.9]# mkdir /etc/ansible
[root@Manager ansible-2.7.9]# cp -r examples/* /etc/ansible/
```


# 3. 入门案例

环境说明：虚拟机4台：Manager、ADP01、ADP02、ADP03，使用root用户，Manager可以远程免密码登陆到其他3台机器

Ansible配置文件：

- /etc/ansible/ansible.cfg：服务配置文件
- /etc/ansible/hosts：主机清单文件
- /etc/ansible/roles：角色目录

```bash 
# /etc/ansible/hosts

# 定义可以管理的主机信息
ADP01
ADP02
ADP03

# 测试
# ansible正常运行的条件：
# (1) 管理机必须可以免密码登陆其他三台机器（ADP01、ADP02、ADP03）
# (2) 被管理的机器的SELINUX需要禁用
# all代表在所有管理的机器上执行
# -a是指定执行命令
[root@Manager ansible]# ansible all -a "hostname"
ADP03 | CHANGED | rc=0 >>
ADP03

ADP02 | CHANGED | rc=0 >>
ADP02

ADP01 | CHANGED | rc=0 >>
ADP01

```
