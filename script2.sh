#!/bin/bash

# Define the package to check
PACKAGE="git"

echo "--- FOSS Package Inspector ---"

# Check if the package is installed using dpkg (for Debian/Ubuntu)
if dpkg -l | grep -q "^ii  $PACKAGE "; then
    # Get the version number
    VERSION=$(dpkg -l $PACKAGE | grep "^ii" | awk '{print $3}')
    echo "$PACKAGE is instaled on your system."
    echo "Current Version: $VERSION"
    
    # Case statement for package description
    case $PACKAGE in
        "git")
            echo "Purpose: A distributed version control system for tracking changes."
            ;;
        "vim")
            echo "Purpose: A highly configurable text editor for Linux."
            ;;
        *)
            echo "Purpose: Unknown FOSS utility."
            ;;
    esac
else
    echo "Error: $PACKAGE is not instaled. Use 'sudo apt install $PACKAGE' first."
fi

