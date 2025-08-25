# Cursor Profile Launcher for macOS

This is a macOS conversion of the Windows MultipleCursor batch file, allowing you to run multiple instances of Cursor IDE simultaneously with separate profiles.

## Files Included

1. **cursor-launcher.sh** - Basic version that closely mirrors the original Windows functionality
2. **cursor-launcher-enhanced.sh** - Enhanced version with additional macOS-specific features
3. **README_macOS.md** - This instruction file

## Features

### Basic Version (cursor-launcher.sh)
- Launch multiple Cursor profiles (Default, Profile 2-4, Custom)
- Optional project directory selection
- Memory limit configuration
- Persistent launcher window

### Enhanced Version (cursor-launcher-enhanced.sh) - Recommended
- All basic features plus:
- Automatic Cursor installation detection
- Colored terminal interface
- Profile management (list, delete profiles)
- Better error handling and validation
- Drag-and-drop folder support
- Profile size information

## Installation

1. **Download the scripts** to your desired location (e.g., `~/Scripts/` or `~/Desktop/`)

2. **Make the scripts executable:**
   ```bash
   chmod +x cursor-launcher.sh
   chmod +x cursor-launcher-enhanced.sh
   ```

3. **Ensure Cursor is installed** at one of these locations:
   - `/Applications/Cursor.app/Contents/MacOS/Cursor` (standard installation)
   - `/usr/local/bin/cursor`
   - `/opt/homebrew/bin/cursor`
   - `~/Applications/Cursor.app/Contents/MacOS/Cursor`

   If Cursor is installed elsewhere, the enhanced script will prompt you for the path.

## Usage

### Running the Script

**Option 1: From Terminal**
```bash
./cursor-launcher-enhanced.sh
```

**Option 2: Double-click in Finder**
- Right-click the script → "Open With" → "Terminal"
- Or set Terminal as the default app for .sh files

**Option 3: Create an Alias (Optional)**
```bash
# Add to your ~/.zshrc or ~/.bash_profile
alias cursor-multi="~/path/to/cursor-launcher-enhanced.sh"
```

### Menu Options

1. **Launch Default profile** - Uses the default Cursor profile
2. **Launch Profile 2-4** - Predefined numbered profiles
3. **Launch Custom profile** - Create/use a custom named profile
4. **List existing profiles** - View all created profiles and their sizes
5. **Delete a profile** - Remove unwanted profiles
6. **Exit** - Close the launcher

### Profile Management

- **Profiles are stored in:** `~/.cursor_profiles/`
- **Each profile contains:** Extensions, settings, window layouts, AI conversation history
- **Profile isolation:** Each instance runs independently without conflicts

## How It Works

The launcher uses Cursor's `--user-data-dir` flag to create isolated environments:

```bash
/Applications/Cursor.app/Contents/MacOS/Cursor \
  --user-data-dir "~/.cursor_profiles/ProfileName" \
  --max-memory=16384 \
  "/path/to/project"
```

## Use Cases

- **Frontend + Backend Development:** Work on different parts of your project simultaneously
- **Multiple AI Conversations:** Run separate AI analysis sessions
- **Code Comparison:** Compare different approaches to the same problem
- **Team Collaboration:** Different team members can work on the same codebase
- **Context Separation:** Keep unrelated projects in separate instances

## Troubleshooting

### "Cursor not found" Error
- Verify Cursor is installed in `/Applications/Cursor.app/`
- If installed elsewhere, provide the full path when prompted
- Download Cursor from: https://cursor.sh/

### Permission Denied
```bash
chmod +x cursor-launcher-enhanced.sh
```

### Script Won't Run from Finder
- Right-click → "Open With" → "Terminal"
- Or run from Terminal: `./cursor-launcher-enhanced.sh`

### Profiles Not Saving Settings
- Ensure you have write permissions to `~/.cursor_profiles/`
- Check available disk space

## Differences from Windows Version

### Converted Commands:
- `@echo off` → `#!/bin/bash`
- `setlocal enabledelayedexpansion` → Bash variable handling
- `set /p` → `read -p`
- `goto` → `case` statements and functions
- `start` → Background process execution (`&`)
- `timeout` → `sleep`
- Windows paths → macOS paths

### Enhanced Features (Enhanced Version Only):
- Automatic Cursor detection
- Colored terminal interface
- Profile size display
- Better error handling
- Drag-and-drop support
- Profile deletion functionality

## Security Notes

- Scripts only access Cursor and create profile directories
- No network access or system modifications
- Profile data stored locally in `~/.cursor_profiles/`
- Safe to run with standard user permissions

## Support

If you encounter issues:
1. Ensure Cursor is properly installed
2. Check file permissions (`ls -la cursor-launcher*.sh`)
3. Verify script syntax (`bash -n cursor-launcher-enhanced.sh`)
4. Run from Terminal to see error messages

## Version History

- **v1.0.0** - Initial conversion from Windows batch file
- Added enhanced version with macOS-specific improvements

