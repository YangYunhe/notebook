**软件介绍：**

uv是一个极速的python项目的管理工具，可以下载和管理python中用到的各种工具

中文官方网址：https://uv.doczh.com

**下载地址：**
- https://github.com/astral-sh/uv/releases

**软件安装：**
- 直接解压即可，develop中新建uv文件夹，解压到此文件夹中。

**环境配置：**
- 将uv文件夹的完整路径配置到path中即可

![image](https://img2024.cnblogs.com/blog/3706506/202612/3706506-20261212165356259-2141295785.png)

验证是否安装成功，打开cmd输入以下指令（如果 WindowsTerminal 已经打开了，则关闭再打开）：
```powershell
uv --version
uv 0.13.14 (4cfccfead 2026-12-10 x86_64-pc-windows-msvc)
```

默认情况下，uv 下载依赖是到国外站点：https://test.pypi.org/simple
速度很慢。推荐将下载的镜像源改为国内站点。
uv支持项目级配置和系统级配置两种方案，项目级优先级高，但是需要每个项目都配置，比较麻烦。推荐采用系统级配置。
系统配置方式如下：

- Windows系统，在 CMD 运行如下命令：（清华大学节点）
```powershell
setx UV_DEFAULT_INDEX "https://pypi.tuna.tsinghua.edu.cn/simple"
```

- 常见的国内镜像站点有：
  - 阿里云：https://mirrors.aliyun.com/pypi/simple/
  - 腾讯云：https://mirrors.cloud.tencent.com/pypi/simple/
  - 火山引擎：https://mirrors.volces.com/pypi/simple/
  - 华为云：https://mirrors.huaweicloud.com/repository/pypi/simple/
  - 清华大学：https://pypi.tuna.tsinghua.edu.cn/simple/
  - 中国科学技术大学：https://pypi.mirrors.ustc.edu.cn/simple/