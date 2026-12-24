中文 | [English](README_en_US.md) | [日本語](README_ja_JP.md)

# 开拓者 • 欢愉 Grub 主题

> icons文件夹来自voidlhf/StarRailGrubThemes

> 用gimp手搓做完了才看到有figma模板(笨蛋)，所以图都是自己做的

## 主题预览

| 星 • 欢愉 | 穹 • 欢愉 |
|-----------|-----------|
| ![Stella](./preview/Stella_en.png) | ![Caelus](./preview/Caelus_en.png) |

其他语言预览转到`preview/`文件夹

## 前置依赖

* `git`（用安装脚本从仓库拉取主题时需要）
* `tar`、`sudo` 和正常的 GRUB 环境
* 安装脚本用的是 bash，别拿 `sh` 跑

## 安装方式
使用安装脚本安装
```bash
sudo bash install.sh
```
使用Release的tar包进行安装
```bash
sudo tar -xvf <主题文件名>.tar -C /usr/share/grub/themes
```
然后编辑`/etc/default/grub`文件，让**GRUB_THEME=**这个参数后填的是你解压后的theme.txt的路径
如果已经有 GRUB_THEME= 这个参数，使用新的值替换它，或者将其用`#`注释掉
最后，记得**update-grub**，update-grub仅限Debian系，其他的Linux发行版看下面
```bash
sudo update-grub
```
比如，这里安装了Stella（星）的en（英文）主题，解包应该用`sudo tar -xvf Stella_Elation_en.tar -C /usr/share/grub/themes`，grub配置里应该有`GRUB_THEME="/usr/share/grub/themes/Stella_Elation_en/theme.txt"`这一行，并且`sudo update-grub`的输出中应该有`Found theme: /usr/share/grub/themes/Stella_Elation_en/theme.txt`这一行

其他发行版的话，`update-grub` 可能没有，换成重新生成 grub 配置就行：
```bash
# Arch / 大多数发行版
sudo grub-mkconfig -o /boot/grub/grub.cfg
# Fedora / RHEL 系
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 解析

* 背景为四星光锥"未来，有我们在一起"
* 字体为Noto Sans Bold

## ToDo

- 补充卸载说明

## LICENSE

本项目使用 GPLv3 协议，详见 [LICENSE](./LICENSE)。
