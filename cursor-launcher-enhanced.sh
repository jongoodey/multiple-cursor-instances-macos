#!/bin/bash

# Enhanced Cursor Profile Launcher for macOS
# Converted and enhanced from Windows batch file
# Supports both bash and zsh shells

set -e  # Exit on error

# Configuration
SCRIPT_NAME="Cursor Profile Launcher"
VERSION="1.0.0"
CURSOR_PROFILES_DIR="$HOME/.cursor_profiles"

# Colors for better UI
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Function to print colored text
print_color() {
    local color=$1
    local text=$2
    echo -e "${color}${text}${NC}"
}

# Function to find Cursor installation
find_cursor() {
    local cursor_paths=(
        "/Applications/Cursor.app/Contents/MacOS/Cursor"
        "/usr/local/bin/cursor"
        "/opt/homebrew/bin/cursor"
        "$HOME/Applications/Cursor.app/Contents/MacOS/Cursor"
    )
    
    for path in "${cursor_paths[@]}"; do
        if [ -f "$path" ]; then
            echo "$path"
            return 0
        fi
    done
    
    return 1
}

# Function to setup cursor path
setup_cursor_path() {
    print_color $BLUE "Searching for Cursor installation..."
    
    if cursor_path=$(find_cursor); then
        print_color $GREEN "Found Cursor at: $cursor_path"
    else
        print_color $RED "Cursor not found in standard locations."
        echo ""
        print_color $YELLOW "Please install Cursor from: https://cursor.sh/"
        echo "Or if already installed, please provide the path:"
        read -p "Enter the full path to Cursor executable: " cursor_path
        
        if [ ! -f "$cursor_path" ]; then
            print_color $RED "Error: Cursor executable not found at specified path"
            exit 1
        fi
    fi
}

# Function to create profiles directory
setup_profiles_dir() {
    if [ ! -d "$CURSOR_PROFILES_DIR" ]; then
        print_color $BLUE "Creating profiles directory at $CURSOR_PROFILES_DIR"
        mkdir -p "$CURSOR_PROFILES_DIR"
    fi
}

# Function to display header
show_header() {
    clear
    print_color $CYAN "=================================================="
    print_color $CYAN "         $SCRIPT_NAME v$VERSION"
    print_color $CYAN "=================================================="
    echo ""
}

# Function to show main menu
show_main_menu() {
    show_header
    print_color $GREEN "[1] Launch Default profile"
    print_color $GREEN "[2] Launch Profile 2"
    print_color $GREEN "[3] Launch Profile 3"
    print_color $GREEN "[4] Launch Profile 4"
    print_color $YELLOW "[5] Launch Custom profile"
    print_color $PURPLE "[6] List existing profiles"
    print_color $PURPLE "[7] Delete a profile"
    print_color $RED "[8] Exit"
    echo ""
}

# Function to list existing profiles
list_profiles() {
    show_header
    print_color $BLUE "Existing Cursor Profiles:"
    echo ""
    
    if [ -d "$CURSOR_PROFILES_DIR" ]; then
        local count=0
        for profile in "$CURSOR_PROFILES_DIR"/*; do
            if [ -d "$profile" ]; then
                local profile_name=$(basename "$profile")
                local size=$(du -sh "$profile" 2>/dev/null | cut -f1)
                print_color $GREEN "  • $profile_name ($size)"
                ((count++))
            fi
        done
        
        if [ $count -eq 0 ]; then
            print_color $YELLOW "  No profiles found."
        fi
    else
        print_color $YELLOW "  No profiles directory found."
    fi
    
    echo ""
    read -p "Press Enter to continue..."
}

# Function to delete a profile
delete_profile() {
    show_header
    print_color $RED "Delete Profile"
    echo ""
    
    if [ ! -d "$CURSOR_PROFILES_DIR" ]; then
        print_color $YELLOW "No profiles directory found."
        read -p "Press Enter to continue..."
        return
    fi
    
    print_color $BLUE "Available profiles:"
    local profiles=()
    local count=0
    
    for profile in "$CURSOR_PROFILES_DIR"/*; do
        if [ -d "$profile" ]; then
            local profile_name=$(basename "$profile")
            ((count++))
            profiles+=("$profile_name")
            echo "  [$count] $profile_name"
        fi
    done
    
    if [ $count -eq 0 ]; then
        print_color $YELLOW "No profiles found to delete."
        read -p "Press Enter to continue..."
        return
    fi
    
    echo ""
    read -p "Enter profile number to delete (or 0 to cancel): " choice
    
    if [ "$choice" -eq 0 ] 2>/dev/null; then
        return
    elif [ "$choice" -ge 1 ] 2>/dev/null && [ "$choice" -le $count ] 2>/dev/null; then
        local profile_to_delete="${profiles[$((choice-1))]}"
        print_color $RED "WARNING: This will permanently delete the profile '$profile_to_delete'"
        read -p "Type 'DELETE' to confirm: " confirm
        
        if [ "$confirm" = "DELETE" ]; then
            rm -rf "$CURSOR_PROFILES_DIR/$profile_to_delete"
            print_color $GREEN "Profile '$profile_to_delete' deleted successfully."
        else
            print_color $YELLOW "Deletion cancelled."
        fi
    else
        print_color $RED "Invalid selection."
    fi
    
    read -p "Press Enter to continue..."
}

# Function to get custom profile name
get_custom_profile() {
    show_header
    print_color $YELLOW "Custom Profile Setup"
    echo ""
    
    while true; do
        read -p "Enter custom profile name: " custom_name
        
        if [ -z "$custom_name" ]; then
            print_color $RED "Profile name cannot be empty."
            continue
        fi
        
        # Sanitize profile name
        custom_name=$(echo "$custom_name" | tr -cd '[:alnum:]_-')
        
        if [ -z "$custom_name" ]; then
            print_color $RED "Invalid profile name. Use only letters, numbers, hyphens, and underscores."
            continue
        fi
        
        profile_dir="custom_$custom_name"
        break
    done
}

# Function to launch Cursor
launch_cursor() {
    show_header
    print_color $BLUE "Launching Profile: $profile_dir"
    echo ""
    
    # Get optional project directory
    read -p "Enter project directory (optional, or drag folder here): " project_dir
    
    # Clean up the project directory path (remove quotes and handle spaces)
    if [ -n "$project_dir" ]; then
        project_dir=$(echo "$project_dir" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | sed "s/^['\"]//;s/['\"]$//")
        
        if [ ! -d "$project_dir" ]; then
            print_color $YELLOW "Warning: Directory '$project_dir' does not exist."
            read -p "Continue anyway? (y/N): " continue_choice
            if [[ ! "$continue_choice" =~ ^[Yy]$ ]]; then
                return
            fi
        fi
    fi
    
    # Get optional memory limit
    read -p "Enter memory limit in MB (default: 16384): " memory_limit
    memory_limit=${memory_limit:-16384}
    
    # Validate memory limit
    if ! [[ "$memory_limit" =~ ^[0-9]+$ ]]; then
        print_color $YELLOW "Invalid memory limit. Using default (16384 MB)."
        memory_limit=16384
    fi
    
    echo ""
    print_color $GREEN "Configuration:"
    print_color $BLUE "  Profile: $profile_dir"
    print_color $BLUE "  Memory Limit: ${memory_limit}MB"
    print_color $BLUE "  Project Directory: ${project_dir:-"None"}"
    echo ""
    
    # Create profile directory
    mkdir -p "$CURSOR_PROFILES_DIR/$profile_dir"
    
    # Build Cursor command
    local cursor_cmd="\"$cursor_path\" --user-data-dir \"$CURSOR_PROFILES_DIR/$profile_dir\" --max-memory=$memory_limit"
    
    if [ -n "$project_dir" ]; then
        cursor_cmd="$cursor_cmd \"$project_dir\""
    fi
    
    print_color $GREEN "Starting Cursor..."
    
    # Launch Cursor in background
    eval "$cursor_cmd" > /dev/null 2>&1 &
    local cursor_pid=$!
    
    sleep 2
    
    # Check if Cursor is still running
    if kill -0 $cursor_pid 2>/dev/null; then
        print_color $GREEN "✓ Cursor launched successfully with profile '$profile_dir'"
        print_color $BLUE "  PID: $cursor_pid"
    else
        print_color $RED "✗ Failed to launch Cursor"
        read -p "Press Enter to continue..."
        return
    fi
    
    echo ""
    print_color $YELLOW "[1] Launch another profile"
    print_color $YELLOW "[2] Return to main menu"
    print_color $RED "[3] Exit"
    echo ""
    
    read -p "Enter your choice (1-3): " next_action
    case $next_action in
        1) main_loop ;;
        2) return ;;
        3) exit 0 ;;
        *) return ;;
    esac
}

# Function to handle profile selection
handle_profile_choice() {
    case $1 in
        1) profile_dir="Default" ;;
        2) profile_dir="Profile2" ;;
        3) profile_dir="Profile3" ;;
        4) profile_dir="Profile4" ;;
        5) get_custom_profile ;;
        *) return 1 ;;
    esac
    return 0
}

# Main loop
main_loop() {
    while true; do
        show_main_menu
        read -p "Enter your choice (1-8): " menu_choice
        
        case $menu_choice in
            1|2|3|4|5)
                if handle_profile_choice $menu_choice; then
                    launch_cursor
                fi
                ;;
            6)
                list_profiles
                ;;
            7)
                delete_profile
                ;;
            8)
                print_color $GREEN "Thank you for using $SCRIPT_NAME!"
                exit 0
                ;;
            *)
                print_color $RED "Invalid choice. Please try again."
                sleep 1
                ;;
        esac
    done
}

# Main execution
main() {
    # Check if running on macOS
    if [[ "$OSTYPE" != "darwin"* ]]; then
        print_color $RED "This script is designed for macOS only."
        exit 1
    fi
    
    setup_cursor_path
    setup_profiles_dir
    main_loop
}

# Run main function
main "$@"

