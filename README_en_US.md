[中文](README.md) | English | [日本語](README_ja_JP.md)

# Trailblazer • Elation GRUB Theme

> The icons folder comes from voidlhf/StarRailGrubThemes

> I made all the images by hand in GIMP and only found out about the Figma template afterwards (oops), so the art here is all my own work

## Theme Preview

| Stella • Elation | Caelus • Elation |
|------------------|------------------|
| ![Stella](./preview/Stella_en.png) | ![Caelus](./preview/Caelus_en.png) |

Previews in other languages are in the `preview/` folder

## Prerequisites

* `git` (needed when using the install script to fetch the theme from the repository)
* `tar`, `sudo`, and a normal GRUB setup
* The install script is written for bash, so don't run it with `sh`

## Installation
Install with the install script:
```bash
sudo bash install.sh
```
Or install from a Release tar archive:
```bash
sudo tar -xvf <theme-file-name>.tar -C /usr/share/grub/themes
```
Then edit `/etc/default/grub` and set **GRUB_THEME=** to the path of the `theme.txt` you just extracted.
If a `GRUB_THEME=` entry already exists, replace its value with the new one or comment it out with `#`.
Finally, remember to run **update-grub** (Debian-based distros only; see below for other distros):
```
sudo update-grub
```
For example, if you install the en theme for Stella, extract it with `sudo tar -xvf Stella_Elation_en.tar -C /usr/share/grub/themes`, your GRUB config should contain the line `GRUB_THEME="/usr/share/grub/themes/Stella_Elation_en/theme.txt"`, and the output of `sudo update-grub` should include the line `Found theme: /usr/share/grub/themes/Stella_Elation_en/theme.txt`

On other distros, `update-grub` might not exist; just regenerate the GRUB config instead:
```bash
# Arch / most distros
sudo grub-mkconfig -o /boot/grub/grub.cfg
# Fedora / RHEL-based
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

## Details

* Background: 4-star Light Cone "Tomorrow, Together"
* English font: Noto Sans Bold

## ToDo

- Add installation and uninstallation instructions
- Add themes for more characters or languages

## LICENSE

This project is licensed under GPLv3. See [LICENSE](./LICENSE) for details.
