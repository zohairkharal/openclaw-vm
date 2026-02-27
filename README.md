# OpenClawVM

**Secure, isolated environment for running OpenClaw**

A one-click macOS app that creates a virtual machine for safely running OpenClaw in complete isolation from your personal computer.

## 🎯 Features

- **One-Click Setup** - Automatically downloads and configures everything
- **Complete Isolation** - OpenClaw runs in a separate Linux VM
- **User-Friendly GUI** - No technical knowledge required
- **Auto-Installs UTM** - Free VM software (no license needed)
- **Shared Folder** - Easy file transfer between Mac and VM
- **Secure by Design** - VM has no access to your personal files

## 📋 Requirements

- macOS 11.0 (Big Sur) or later
- 4GB RAM (8GB recommended)
- 10GB free disk space
- Internet connection (for downloading VM image)

## 🚀 Quick Start

1. **Download** `OpenClawVM.dmg`
2. **Drag** `OpenClawVM.app` to your Applications folder
3. **Double-click** to launch
4. Click **"Setup VM"** (first time only)
5. Click **"Launch VM"** to start

## 🔒 Security

- **Complete Isolation**: VM runs separately from macOS
- **No File Access**: Cannot access your Documents, Desktop, etc.
- **Network Isolation**: Controlled internet access only
- **Easy Reset**: Delete VM anytime to start fresh
- **System Trash**: Files go to macOS trash, recoverable

## 📁 Shared Folder

Files are shared between your Mac and VM:

| Mac Location | VM Location |
|--------------|-------------|
| `~/Documents/OpenClaw-Shared` | `/mnt/share` |

## 🖥️ What's Inside

- **UTM**: Free virtualization software
- **Alpine Linux**: Lightweight OS (50MB)
- **OpenClaw**: Pre-configured and ready to use
- **Docker**: For containerized environments
- **Development Tools**: Python, Node.js, Git

## 🎮 Usage

### First Time Setup
1. Launch OpenClawVM
2. Click "Setup VM"
3. Wait for download (~5 minutes)
4. VM will boot automatically

### Daily Use
1. Launch OpenClawVM
2. Click "Launch VM"
3. UTM window opens with VM running
4. Use OpenClaw inside the VM
5. Close UTM window when done

### Transfer Files
1. Put files in `~/Documents/OpenClaw-Shared` on Mac
2. Access in VM at `/mnt/share`
3. Changes sync both ways

## 🆘 Troubleshooting

### "UTM not found"
The app will offer to download and install UTM automatically. Click "Install UTM".

### VM won't start
1. Open OpenClawVM
2. Click "Delete VM"
3. Click "Setup VM" again

### Slow performance
- Allocate more RAM in UTM settings
- Close other applications
- Ensure Mac has 8GB+ RAM

### Network issues
VM uses "Shared Network" mode which should work with most setups. Check UTM network settings if issues persist.

## 🗑️ Uninstall

1. Delete OpenClawVM app
2. Delete VM in UTM (if created)
3. Delete `~/.openclaw-vm` folder
4. Delete UTM app (optional)

## 📄 License

MIT License - See LICENSE file

## 🙋 Support

- Issues: [github.com/zohairkharal/openclaw-vm/issues](https://github.com/zohairkharal/openclaw-vm/issues)
- UTM: [docs.getutm.app](https://docs.getutm.app)

## ⚠️ Disclaimer

This tool provides isolation but not absolute security. Use at your own risk for sensitive operations.
