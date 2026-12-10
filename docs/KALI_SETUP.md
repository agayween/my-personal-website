# Kali Linux Fresh-Boot Development Setup

## Environment
- Device: Lenovo ThinkPad 20L8S0AS00
- OS: Kali Linux Rolling, 64-bit
- Desktop: XFCE
- User: kali
- Storage: Non-persistent Kali USB
- Project: Personal Website

## 1. Update Kali
    sudo apt update

## 2. Install development tools
    sudo apt install -y git code-oss xbindkeys xfce4-screenshooter

## 3. Configure Git identity
    git config --global user.name "agayween"
    git config --global user.email "agayween@gmail.com"

## 4. Create project directory
    mkdir -p ~/Projects

## 5. Clone the website repository
    git clone https://github.com/agayween/my-personal-website.git ~/Projects/my-personal-website

If the directory already exists:
    cd ~/Projects/my-personal-website
    git pull origin main

## 6. Open the project
    code-oss ~/Projects/my-personal-website

## 7. Publish website changes
From the project directory:
    git add .
    git commit -m "Describe your changes"
    git push origin main

GitHub HTTPS authentication requires a Personal Access Token.
Use a short-lived token with Contents read/write access to this
repository only. Enter it at the terminal password prompt.
Never save or publish the token.

## 8. Verify the live website
https://agayween.github.io/my-personal-website/

## Important recovery notes
- This Kali USB is intentionally non-persistent.
- Local files, SSH keys, and user configuration may disappear
  after reboot.
- GitHub is the source of truth for project files.
- Keep an independent backup of this documentation.
- Never commit passwords, tokens, private keys, or credentials.
- The Logitech M520 middle-click screenshot shortcut is already
  configured; do not change it unless needed.
