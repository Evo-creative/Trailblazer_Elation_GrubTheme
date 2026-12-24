[中文](README.md) | [English](README_en_US.md) | 日本語

# 開拓者 • 愉悦 GRUBテーマ

> iconsフォルダは voidlhf/StarRailGrubThemes からお借りしています

> GIMPで手作業で作り終わってからFigmaテンプレートの存在に気づきました（ドジ）、なので画像は全部自作です

## テーマプレビュー

| ステラ • 愉悦 | 穹 • 愉悦 |
|--------------|-----------|
| ![Stella](./preview/Stella_en.png) | ![Caelus](./preview/Caelus_en.png) |

他の言語のプレビューは `preview/` フォルダにあります

## 前提条件

* `git`（インストールスクリプトでリポジトリからテーマを取得する場合に必要）
* `tar`、`sudo`、そして普通に動く GRUB 環境
* インストールスクリプトは bash 用なので、`sh` では実行しないでください

## インストール方法
インストールスクリプトを使う場合：
```bash
sudo bash install.sh
```
Release の tar パッケージを使う場合：
```bash
sudo tar -xvf <テーマファイル名>.tar -C /usr/share/grub/themes
```
次に `/etc/default/grub` を編集し、**GRUB_THEME=** の値に解凍した `theme.txt` のパスを設定します。
すでに `GRUB_THEME=` がある場合は、新しい値に書き換えるか `#` でコメントアウトしてください。
最後に **update-grub** を忘れずに（Debian 系のみ。他のディストリビューションは下記参照）：
```
sudo update-grub
```
たとえば Stella の en テーマをインストールする場合、`sudo tar -xvf Stella_Elation_en.tar -C /usr/share/grub/themes` で解凍し、GRUB の設定に `GRUB_THEME="/usr/share/grub/themes/Stella_Elation_en/theme.txt"` の行があればOKです。`sudo update-grub` の出力に `Found theme: /usr/share/grub/themes/Stella_Elation_en/theme.txt` の行が出ていれば成功です。

他のディストリビューションでは `update-grub` がないことがあるので、GRUB の設定を再生成してください：
```bash
# Arch / ほとんどのディストリビューション
sudo grub-mkconfig -o /boot/grub/grub.cfg
# Fedora / RHEL 系
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 詳細

* 背景：四星光円錐「みんなで一緒に未来へ」
* 英語フォント：Noto Sans Bold

## ToDo

- インストールとアンインストールの手順を追加
- より多くのキャラクターや言語のテーマを追加

## LICENSE

このプロジェクトは GPLv3 ライセンスです。詳細は [LICENSE](./LICENSE) を参照してください。
