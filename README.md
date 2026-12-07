# GRUB Themes

A collection of 11 custom GRUB2 bootloader themes for Linux with a unified installer, multi-resolution presets (`1080p` / `2K` / `4K` / `auto`), and automatic config backup.

[![Downloads](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhashirsajid58200p%2Fgrub-themes%2Fstats%2Fbadges%2Ftotal.json&style=flat-square)](https://www.gnome-look.org/u/hashirsajid58200d/products)
[![Patreon](https://img.shields.io/badge/Patreon-Support%20My%20Work-FF424D?style=flat-square&logo=patreon&logoColor=white)](https://www.patreon.com/c/HashirSajid)
[![Discord](https://img.shields.io/badge/Discord-hashirsajid58200p-5865F2?style=flat-square&logo=discord&logoColor=white)](https://discord.com/users/1348037205976940547)
[![X](https://img.shields.io/badge/X-%40hs58200p-000000?style=flat-square&logo=x&logoColor=white)](https://x.com/hs58200p)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-3B82F6?style=flat-square)](./LICENSE)

> If these themes improved your boot screen, star the repo or [support my work on Patreon](https://www.patreon.com/c/HashirSajid).

## Themes

| [Forest Dawn](https://github.com/hashirsajid58200p/forest-dawn-grub-theme) | [Windows XP Bliss](https://github.com/hashirsajid58200p/windows-xp-bliss-grub-theme) |
| :---: | :---: |
| ![Forest Dawn](Forest%20Dawn/preview.jpg) | ![Windows XP Bliss](Windows%20xp%20Bliss/preview.jpg) |

| [Earth and Moon](https://github.com/hashirsajid58200p/earth-and-moon-grub-theme) | [Star Wars Posters](https://github.com/hashirsajid58200p/star-wars-posters-grub-theme) |
| :---: | :---: |
| ![Earth and Moon](Earth%20and%20Moon/preview.jpg) | ![Star Wars Posters](Star%20Wars%20Posters/preview.jpg) |

| [Goku Drinking Coffee](https://github.com/hashirsajid58200p/goku-drinking-coffee-grub-theme) | [Goku and Vegeta](https://github.com/hashirsajid58200p/goku-and-vegeta-grub-theme) |
| :---: | :---: |
| ![Goku Drinking Coffee](Goku/Goku%20Drinking%20Coffee/preview.jpg) | ![Goku and Vegeta](Goku/Goku%20and%20Vegeta/preview.jpg) |

| [Goku UI](https://github.com/hashirsajid58200p/goku-ui-grub-theme) | [Minions](https://github.com/hashirsajid58200p/minions-grub-theme) |
| :---: | :---: |
| ![Goku UI](Goku/Goku%20UI/preview.jpg) | ![Minions](Minions/preview.jpg) |

| [GTA VI Poster I](https://github.com/hashirsajid58200p/gta-06-poster-01-grub-theme) | [GTA VI Poster II](https://github.com/hashirsajid58200p/gta-06-poster-02-grub-theme) |
| :---: | :---: |
| ![GTA VI Poster I](GTA%20VI/GTA%20VI%20Poster%20I/preview.jpg) | ![GTA VI Poster II](GTA%20VI/GTA%20VI%20Poster%20II/preview.jpg) |

### [The Nun](https://github.com/hashirsajid58200p/the-nun-grub-theme)

![The Nun](The%20Nun/preview.jpg)

## Install

```bash
git clone https://github.com/hashirsajid58200p/grub-themes.git
cd grub-themes
sudo ./install.sh
```

Works on Debian/Ubuntu, Arch, Fedora/RHEL, and openSUSE (auto-detects `grub` and `grub2`). Want a smaller download? Clone any individual repo from the gallery above.

### Options

```text
sudo ./install.sh -t "Forest Dawn" -r 1080p   # Install by theme name or number (1-11)
sudo ./install.sh -t 2 --uninstall            # Remove selected theme
sudo ./install.sh --restore                   # Restore latest /etc/default/grub backup
./install.sh --help                           # List themes and flags
```

<details>
<summary>Use watermark-free backgrounds</summary>

Each theme folder includes `No watermark version – rename and place in assets folder.jpg`. Copy it over `<theme-folder>/assets/background.jpg` before running `sudo ./install.sh`.

</details>

## License

[GPL-3.0](./LICENSE) — applies to the theme layouts and installer scripts. Third-party artwork and trademarks belong to their respective owners and are included for personal, non-commercial use.
