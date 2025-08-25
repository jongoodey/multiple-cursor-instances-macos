# MultipleCursor Windows Batch File Analysis

## Project Purpose
The MultipleCursor project allows running multiple instances of Cursor IDE simultaneously on the same codebase by creating isolated profiles with separate user data directories.

## Key Functionality of cursor-launcher.bat

### Main Features:
1. **Profile Management**: Creates isolated Cursor profiles (Default, Profile 2-4, or custom named profiles)
2. **Menu System**: Interactive menu for selecting profiles and options
3. **Custom Profile Creation**: Allows users to create custom named profiles
4. **Project Directory Selection**: Optional project directory specification
5. **Memory Limit Configuration**: Configurable memory limit (default 16GB)
6. **Persistent Launcher**: Creates a persistent script that stays open while Cursor runs

### Technical Implementation:
- Uses `--user-data-dir` flag to create isolated environments
- Each profile gets its own user data directory
- Launches Cursor with specific profile and optional project directory
- Creates a temporary batch script for persistence
- Handles memory limits and window management

### Key Commands Used:
- `setlocal enabledelayedexpansion` - Enable variable expansion
- `set /p` - Get user input
- `if` statements for menu logic
- `goto` for flow control
- `start` command to launch Cursor in new window
- `timeout` for delays
- File path handling for Windows

### Profile Structure:
- Default profile: Uses "Default" directory
- Numbered profiles: "Profile2", "Profile3", "Profile4"
- Custom profiles: User-defined names
- Each profile maintains separate extensions, layouts, and AI history

This needs to be converted to work on macOS using bash/zsh with equivalent functionality.

