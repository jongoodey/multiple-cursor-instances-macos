# Multiple Cursor Instances for macOS

Run multiple instances of [Cursor IDE](https://cursor.sh/) simultaneously on macOS with separate profiles and isolated environments.

**Inspired by**: [MultipleCursor for Windows](https://github.com/rinadelph/MultipleCursor) by rinadelph

## 🚀 What This Does

This tool allows you to:
- Launch multiple Cursor IDE windows at the same time
- Keep each instance completely separate (different extensions, settings, AI conversations)
- Work on different projects simultaneously without conflicts
- Switch between different development environments easily

## 📁 Files Included

- `cursor-launcher.sh` - Basic launcher (mirrors original Windows functionality)
- `cursor-launcher-enhanced.sh` - Enhanced version with better UI
- `Cursor Profile Launcher.app` - **Recommended** macOS app bundle (double-click to run!)
- `Cursor Profile Launcher for macOS.md` - Detailed technical documentation

## 🛠 Installation

### Quick Start (Easiest Method)
1. Click the green **"Code"** button above → **"Download ZIP"**
2. Extract the ZIP file to your Desktop or preferred location
3. **Double-click** `Cursor Profile Launcher.app` to run!
4. That's it! The colorful menu will appear.

### Alternative Installation (For Advanced Users)
If you prefer using Terminal or want to run the shell scripts directly:

1. Open **Terminal** (press `Cmd + Space`, type "terminal", press Enter)
2. Navigate and make executable:
   ```bash
   cd ~/Desktop/multiple-cursor-instances-main
   chmod +x *.sh
   ```
3. Run with: `./cursor-launcher-enhanced.sh`

### Prerequisites
Make sure Cursor IDE is installed at `/Applications/Cursor.app/`
- If not installed, download from: https://cursor.sh/

## 🎯 How to Use (For Beginners)

### Method 1: macOS App (Recommended - Easiest!)
1. **Double-click** `Cursor Profile Launcher.app` 
2. A colorful Terminal menu will appear - choose your option!
3. **Bonus**: You can also:
   - Drag the app to your **Dock** for quick access
   - Right-click the app → **"Make Alias"** to create shortcuts
   - Add to your **Applications** folder

### Method 2: Using Finder with Shell Script
1. Open **Finder**
2. Go to where you extracted the files
3. **Right-click** on `cursor-launcher-enhanced.sh`
4. Choose **"Open With"** → **"Terminal"**

### Method 3: Using Terminal
1. Open **Terminal**
2. Navigate to the folder:
   ```bash
   cd ~/Desktop/multiple-cursor-instances-main
   ```
3. Run the script:
   ```bash
   ./cursor-launcher-enhanced.sh
   ```

## 📋 Menu Options Explained

When you run the script, you'll see these options:

1. **Launch Default profile** - Your main Cursor instance (like normal)
2. **Launch Profile 2-4** - Pre-named profiles for different projects
3. **Launch Custom profile** - Create your own named profile
4. **List existing profiles** - See all profiles you've created
5. **Delete a profile** - Remove profiles you no longer need
6. **Exit** - Close the launcher

## 💡 Usage Examples

### Scenario 1: Frontend + Backend Development
1. Choose **"Launch Default profile"** → Open your frontend project
2. Choose **"Launch Profile 2"** → Open your backend project
3. Now you have two separate Cursor windows with different AI conversations!

### Scenario 2: Different Clients/Projects
1. Choose **"Launch Custom profile"** → Name it "ClientA"
2. Choose **"Launch Custom profile"** → Name it "ClientB"
3. Each client's work stays completely separate

### Scenario 3: Experimenting vs Production
1. Use **Default profile** for your main stable work
2. Use **Profile 2** for testing new extensions or experimental code

## 🔧 What Happens Behind the Scenes

- Each profile creates a folder in `~/.cursor_profiles/`
- Your settings, extensions, and AI conversations are saved separately
- Each instance runs independently - no conflicts!
- You can run as many instances as your computer can handle

## ❓ Troubleshooting

### "Permission denied" error
```bash
chmod +x cursor-launcher-enhanced.sh
```

### "Cursor not found" error
- Make sure Cursor is installed in `/Applications/Cursor.app/`
- Download from: https://cursor.sh/

### Script opens in text editor instead of running
- **Right-click** the script → **"Open With"** → **"Terminal"**

### Script won't run from double-click
- Use the right-click method above
- Or run from Terminal using the commands in "How to Use"

## 🎨 Features

✅ **Native macOS App Bundle** - Double-click to run, add to Dock  
✅ Automatic Cursor detection  
✅ Colorful, user-friendly interface  
✅ Profile management (create, list, delete)  
✅ Optional project directory selection  
✅ Memory limit configuration  
✅ Drag-and-drop folder support  
✅ Profile size information  
✅ Safe error handling  
✅ Desktop shortcut included  

## 🤝 Contributing

Feel free to:
- Report bugs by creating an issue
- Suggest improvements
- Submit pull requests

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Credits

- **Inspired by**: [MultipleCursor for Windows](https://github.com/rinadelph/MultipleCursor) by [rinadelph](https://github.com/rinadelph)
- **macOS Conversion**: Adapted and enhanced for macOS with additional features
- **Original Windows Concept**: All credit to the original Windows batch file implementation

---

**Need help?** Create an issue in this repository and we'll help you get it working! 🚀