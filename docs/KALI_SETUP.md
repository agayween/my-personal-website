# Kali Linux Fresh-Boot Development Setup

## Environment
- Device: Lenovo ThinkPad 20L8S0AS00
- OS: Kali Linux Rolling, 64-bit
- Desktop: XFCE
- User: kali
- Storage: Non-persistent Kali Live USB

## After every reboot

### 1. Create the project directory

    mkdir -p ~/Projects
    cd ~/Projects

### 2. Clone the repository

    git clone https://github.com/agayween/my-personal-website.git
    cd my-personal-website

If the repository already exists:

    cd ~/Projects/my-personal-website
    git pull --ff-only origin main

### 3. Restore the development environment

    chmod +x scripts/*.sh
    ./scripts/restore-kali.sh

The recovery script:
- Installs required tools only when missing.
- Restores Git identity.
- Restores the screenshot script to ~/snap.sh.
- Restores the Logitech M520 middle-click screenshot binding.
- Starts xbindkeys.

### 4. Open the project

    code-oss ~/Projects/my-personal-website

## Screenshot shortcut

Middle-click (button 2) on the Logitech M520:
- Opens region selection.
- Saves screenshots in ~/Pictures.
- Copies the PNG to the clipboard.
- Opens the image in Ristretto.

## Health monitoring

Run:

    ./scripts/kali-health.sh

## Publish website changes

From the project directory:

    git add .
    git diff --cached
    git commit -m "Describe your changes"
    git push origin main

GitHub HTTPS authentication may require a Personal Access Token.
Never commit passwords, tokens, private keys, or credentials.

## Live website

https://agayween.github.io/my-personal-website/

## Backup and recovery notes

- This Kali USB is intentionally non-persistent.
- Local files and settings may disappear after reboot.
- GitHub is the source of truth for project files.
- Keep an independent backup of important documentation.
- Never commit private diagnostic logs or credentials.
