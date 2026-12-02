# Інструкція з міграції NixOS на ноутбук (Ryzen 5 4500U / Vega)

## Крок 1. Встановлення базової NixOS на ноутбук
1. Завантаж **NixOS Graphical ISO (LTS, 64-bit Intel/AMD)** і запиши на флешку.
2. Завантажся з флешки у режимі **UEFI**.
3. У графічному інсталяторі:
   * **Desktop:** вибери **No desktop** (мінімальна система).
   * **Partitions:** вибери **Erase disk** → **btrfs** → **Swap (no Hibernate)** → постав галочку **Encrypt system (LUKS)** (рекомендовано для ноутбука).
   * **User:** створи користувача `vp` (або онови ім'я в `modules/system.nix`).
4. Перезавантаж ноутбук і залогінься в консолі (TTY).

---

## Крок 2. Підключення Wi-Fi та клонування конфігів
1. Підключись до Wi-Fi:
   ```bash
   nmtui
   ```
2. Клонуй свій GitHub-репозиторій з конфігами:
   ```bash
   nix-shell -p git --run "git clone https://github.com/<ТВОЄ_ІМЯ>/<РЕПО>.git ~/dotfiles"
   ```

---

## Крок 3. ВАЖЛИВО — збережи налаштування завантажувача ноутбука!
У VM використовувався `GRUB` на `/dev/vda`. На реальному UEFI-ноутбуці інсталятор згенерує правильний блок `boot.loader` (зазвичай `systemd-boot` або `grub` з `efiSupport`).

1. Подивись, який `boot.loader` згенерував інсталятор ноутбука:
   ```bash
   grep -A 5 "boot.loader" /etc/nixos/configuration.nix
   ```
2. Скопіюй ці рядки в `~/dotfiles/nixos-config/modules/system.nix` **замість** VM-рядків:
   ```nix
   # Замінити VM-блок (grub /dev/vda) на той, що був у /etc/nixos/configuration.nix ноутбука, наприклад:
   boot.loader.systemd-boot.enable = true;
   boot.loader.efi.canTouchEfiVariables = true;
   ```
3. **НЕ замінюй** `/etc/nixos/hardware-configuration.nix` — він унікальний для SSD, LUKS і заліза ноутбука!

---

## Крок 4. Застосування NixOS-конфігурації та дотфайлів
1. Скопіюй модулі NixOS у `/etc/nixos/` (не чіпаючи `hardware-configuration.nix`):
   ```bash
   sudo cp ~/dotfiles/nixos-config/configuration.nix /etc/nixos/
   sudo cp -r ~/dotfiles/nixos-config/modules /etc/nixos/
   ```
2. Збери і застосуй систему:
   ```bash
   sudo nixos-rebuild switch
   ```
3. Скопіюй користувацькі конфіги та шпалери:
   ```bash
   mkdir -p ~/.config ~/Pictures ~/.local/share/easyeffects
   cp -r ~/dotfiles/config/* ~/.config/
   cp ~/dotfiles/inputrc ~/.inputrc
   cp -r ~/dotfiles/wallpapers ~/Pictures/wallpapers
   cp -r ~/.config/easyeffects/* ~/.local/share/easyeffects/
   chmod +x ~/.config/sway/*.sh ~/.config/waybar/gpu.sh
   ```
4. Перезавантаж ноутбук:
   ```bash
   reboot
   ```

---

## Крок 5. Одноразові кроки після першого входу у Sway
1. **Rust / Cargo:**
   ```bash
   rustup default stable
   ```
2. **EasyEffects (запускати з терміналу `foot` всередині Sway, НЕ по SSH!):**
   ```bash
   easyeffects -l Clean-Meetings
   easyeffects -l Balanced-Laptop
   ```
   *(Можна також просто відкрити `easyeffects` через `Win + D` і вибрати пресети в меню Presets.)*
3. **WireGuard / IPSec VPN:**
   ```bash
   nmcli connection import type wireguard file ~/my-vpn.conf
   ```
   Або додай IPSec/WireGuard через іконку мережі в треї (`nm-connection-editor`).
4. **Прибери тимчасовий SSH-ключ від VM** (якщо більше не потрібен):
   Видали рядок із `id_ed25519_nixos_vm` у `~/.ssh/authorized_keys`.

---

## Шпаргалка по гарячих клавішах
* `Win + Enter` — термінал `foot`
* `Win + D` — лаунчер `fuzzel`
* `Win + Q` — закрити вікно
* `Win + F` — повноекранний режим (fullscreen)
* `Win + M` — згрупувати у таби / розгорнути під Waybar
* `Win + Ctrl + h/j/k/l` — змінити розмір вікна
* `Win + Ctrl + B` — сховати / показати Waybar
* `Win + Shift + T` — перемкнути Світлу ↔ Темну тему
* `Win + Shift + S` або `Print` — скріншот області з редактором (як Lightshot)
* `Shift + Print` — скріншот усього екрана
* `Win + Shift + V` — історія буфера обміну
* `Win + Shift + N` — увімкнути / вимкнути нічний режим (`gammastep`)
* `Win + Shift + C` — перезавантажити конфіг Sway
* `Win + Escape` — заблокувати екран (`swaylock`)
* `Alt + Shift` — перемикання мови EN / UA
