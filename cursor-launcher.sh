#!/bin/bash

# Cursor Profile Launcher for macOS
# Converted from Windows batch file to bash/zsh
# Allows running multiple instances of Cursor IDE with separate profiles

# Set default cursor path - adjust if Cursor is installed elsewhere
cursor_path="/Applications/Cursor.app/Contents/MacOS/Cursor"

# Check if Cursor exists at the default path
if [ ! -f "$cursor_path" ]; then
    echo "Cursor not found at $cursor_path"
    echo "Please set the correct path to Cursor executable"
    read -p "Enter the full path to Cursor executable: " cursor_path
    if [ ! -f "$cursor_path" ]; then
        echo "Error: Cursor executable not found at specified path"
        exit 1
    fi
fi

# Main menu function
main_menu() {
    clear
    echo "=================================================="
    echo "              CURSOR PROFILE LAUNCHER"
    echo "=================================================="
    echo ""
    echo "[1] Launch Default profile"
    echo "[2] Launch Profile 2"
    echo "[3] Launch Profile 3"
    echo "[4] Launch Profile 4"
    echo "[5] Launch Custom profile"
    echo "[6] Exit"
    echo ""
}

# Custom profile function
custom_profile() {
    clear
    echo "=================================================="
    echo "              LAUNCH CUSTOM PROFILE"
    echo "=================================================="
    echo ""
    read -p "Enter custom profile name: " custom_profile_name
    profile_dir="custom_profile_$custom_profile_name"
    launch_cursor
}

# Launch function
launch_cursor() {
    clear
    echo "=================================================="
    echo "              LAUNCHING PROFILE"
    echo "=================================================="
    echo ""
    
    # Get optional project directory
    read -p "Enter project directory (optional): " project_dir
    
    # Get optional memory limit
    read -p "Enter memory limit in MB (default: 16384): " memory_limit
    if [ -z "$memory_limit" ]; then
        memory_limit=16384
    fi
    
    echo ""
    echo "Starting Cursor with profile $profile_dir..."
    echo ""
    
    # Create a persistent launcher script that will stay open
    launch_script="/tmp/cursor_launcher_$(date +%s).sh"
    
    cat > "$launch_script" << EOF
#!/bin/bash
echo "Starting Cursor - Profile: $profile_dir"
echo "Launching Cursor with profile $profile_dir..."
echo "Memory limit: ${memory_limit}MB"
echo "Project directory: $project_dir"
echo ""
echo "This window will stay open while Cursor is running..."
echo "Close this window to force-close Cursor if it becomes unresponsive."
echo ""

# Launch Cursor in a new window
if [ -n "$project_dir" ]; then
    "$cursor_path" --user-data-dir "\$HOME/.cursor_profiles/$profile_dir" --max-memory=${memory_limit} "$project_dir" &
else
    "$cursor_path" --user-data-dir "\$HOME/.cursor_profiles/$profile_dir" --max-memory=${memory_limit} &
fi

cursor_pid=\$!
echo "Cursor instance launched with profile $profile_dir"
echo ""
echo "[1] Launch another profile"
echo "[2] Exit"
echo ""

read -p "Enter your choice (1-2): " next_action
if [ "\$next_action" = "1" ]; then
    exec "$0"
fi
EOF

    chmod +x "$launch_script"
    
    # Launch the script in a new terminal window
    if command -v osascript >/dev/null 2>&1; then
        # Use AppleScript to open a new Terminal window on macOS
        osascript -e "tell application \"Terminal\" to do script \"$launch_script\""
    else
        # Fallback: run in current terminal
        bash "$launch_script"
    fi
    
    echo ""
    echo "Cursor instance launched with profile $profile_dir"
    echo ""
    echo "[1] Launch another profile"
    echo "[2] Exit"
    echo ""
    
    read -p "Enter your choice (1-2): " next_action
    case $next_action in
        1) exec "$0" ;;
        2) exit ;;
        *) exec "$0" ;;
    esac
}

# Main script execution
while true; do
    main_menu
    read -p "Enter your choice (1-6): " menu_choice
    
    case $menu_choice in
        1)
            profile_dir="Default"
            launch_cursor
            ;;
        2)
            profile_dir="Profile2"
            launch_cursor
            ;;
        3)
            profile_dir="Profile3"
            launch_cursor
            ;;
        4)
            profile_dir="Profile4"
            launch_cursor
            ;;
        5)
            custom_profile
            ;;
        6)
            exit
            ;;
        *)
            echo "Invalid choice. Please try again."
            sleep 2
            ;;
    esac
done

