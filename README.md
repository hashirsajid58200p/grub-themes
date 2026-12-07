# GRUB Themes Collection — 11 Custom Linux Bootloader Themes

> A curated pack of **11 custom GRUB & GRUB2 bootloader themes** featuring multi-resolution presets (`1080p` · `2K` · `4K` · `Auto`), 87 OS icons, automatic `/etc/default/grub` backups, clean uninstall/restore, and a unified interactive installer.

[![Downloads](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fhashirsajid58200p%2Fgrub-themes%2Fstats%2Fbadges%2Ftotal.json&style=flat-square)](https://www.gnome-look.org/u/hashirsajid58200d/products)
[![Themes](https://img.shields.io/badge/Themes-11%20Included-F59E0B?style=flat-square)](#theme-gallery)
[![GRUB / GRUB2](https://img.shields.io/badge/GRUB-GRUB%20%26%20GRUB2-111827?style=flat-square&logo=linux&logoColor=white)](#supported-distributions)
[![Resolutions](https://img.shields.io/badge/Resolutions-1080p%20%7C%202K%20%7C%204K%20%7C%20Auto-2563EB?style=flat-square)](#installation)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-3B82F6?style=flat-square)](./LICENSE)

---

## Theme Gallery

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

---

## Installation

### All-in-One Interactive Installer

```bash
git clone https://github.com/hashirsajid58200p/grub-themes.git
cd grub-themes
sudo ./install.sh
```

Choose a theme (`1–11`) and display resolution (`1080p`, `2K`, `4K`, or `Auto`). The installer backs up `/etc/default/grub`, installs only the runtime theme files, and regenerates your GRUB/GRUB2 configuration automatically.

### CLI Options

| Command | Description |
| --- | --- |
| `sudo ./install.sh -t "Forest Dawn" -r 1080p` | Install a theme non-interactively by name or number (`1–11`) |
| `sudo ./install.sh -t 2 --uninstall` | Uninstall the selected theme and clean its active `GRUB_THEME` entry |
| `sudo ./install.sh --restore` | Restore `/etc/default/grub` from the latest timestamped backup |
| `./install.sh --help` | List all 11 themes and available flags |

> Prefer a smaller download? Clone any individual theme repository from the table below instead of the full pack.

---

## Individual Repositories

| # | Theme | Standalone Repository | Direct Install Command |
| :---: | --- | --- | --- |
| 1 | **Earth and Moon** | [`earth-and-moon-grub-theme`](https://github.com/hashirsajid58200p/earth-and-moon-grub-theme) | `sudo ./install.sh -t "Earth and Moon"` |
| 2 | **Forest Dawn** | [`forest-dawn-grub-theme`](https://github.com/hashirsajid58200p/forest-dawn-grub-theme) | `sudo ./install.sh -t "Forest Dawn"` |
| 3 | **Goku and Vegeta** | [`goku-and-vegeta-grub-theme`](https://github.com/hashirsajid58200p/goku-and-vegeta-grub-theme) | `sudo ./install.sh -t "Goku and Vegeta"` |
| 4 | **Goku Drinking Coffee** | [`goku-drinking-coffee-grub-theme`](https://github.com/hashirsajid58200p/goku-drinking-coffee-grub-theme) | `sudo ./install.sh -t "Goku Drinking Coffee"` |
| 5 | **Goku UI** | [`goku-ui-grub-theme`](https://github.com/hashirsajid58200p/goku-ui-grub-theme) | `sudo ./install.sh -t "Goku UI"` |
| 6 | **GTA VI Poster I** | [`gta-06-poster-01-grub-theme`](https://github.com/hashirsajid58200p/gta-06-poster-01-grub-theme) | `sudo ./install.sh -t "GTA VI Poster I"` |
| 7 | **GTA VI Poster II** | [`gta-06-poster-02-grub-theme`](https://github.com/hashirsajid58200p/gta-06-poster-02-grub-theme) | `sudo ./install.sh -t "GTA VI Poster II"` |
| 8 | **Minions** | [`minions-grub-theme`](https://github.com/hashirsajid58200p/minions-grub-theme) | `sudo ./install.sh -t "Minions"` |
| 9 | **Star Wars Posters** | [`star-wars-posters-grub-theme`](https://github.com/hashirsajid58200p/star-wars-posters-grub-theme) | `sudo ./install.sh -t "Star Wars Posters"` |
| 10 | **The Nun** | [`the-nun-grub-theme`](https://github.com/hashirsajid58200p/the-nun-grub-theme) | `sudo ./install.sh -t "The Nun"` |
| 11 | **Windows XP Bliss** | [`windows-xp-bliss-grub-theme`](https://github.com/hashirsajid58200p/windows-xp-bliss-grub-theme) | `sudo ./install.sh -t "Windows XP Bliss"` |

---

## Supported Distributions

| Distribution Family | GRUB Path | Config Generator |
| --- | --- | --- |
| Ubuntu, Debian, Linux Mint, Pop!_OS, Zorin OS, Kali | `/boot/grub` | `update-grub` |
| Arch Linux, Manjaro, EndeavourOS, Garuda, Void, Gentoo | `/boot/grub` | `grub-mkconfig` |
| Fedora, RHEL, CentOS, Rocky Linux, AlmaLinux | `/boot/grub2` | `grub2-mkconfig` |
| openSUSE Leap / Tumbleweed | `/boot/grub2` | `grub2-mkconfig` |

---

## Watermark-Free Backgrounds (Optional)

Each theme folder includes a clean background without the corner watermark (`No watermark version – rename and place in assets folder.jpg`). Copy it over `<theme-folder>/assets/background.jpg` before running `install.sh` if you prefer a watermark-free wallpaper.

---

## Support & Connect

If these themes made your Linux setup cleaner, you can support my open-source work or follow along for future themes and tools:

[![Patreon](https://img.shields.io/badge/Patreon-Support%20My%20Work-FF424D?style=flat-square&logo=patreon&logoColor=white)](https://www.patreon.com/c/HashirSajid)
[![GitHub](https://img.shields.io/badge/GitHub-hashirsajid58200p-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/hashirsajid58200p)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Hashir%20Sajid-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/hashirsajid)
[![X](https://img.shields.io/badge/X-%40hs58200p-000000?style=flat-square&logo=x&logoColor=white)](https://x.com/hs58200p)

---

## License

Released under the [GNU General Public License v3.0](./LICENSE).

> **Note:** GPL-3.0 applies to the theme configuration, layout, and installer scripts. Any third-party artwork or trademarks belong to their respective owners and are included for personal, non-commercial use.
