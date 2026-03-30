#!/bin/bash

# List of important system directories to audit
DIRECTORIES=("/etc" "/var/log" "/usr/bin" "/home")

echo "--- Disk and Permission Auditor ---"
echo "DIR_PATH | SPACE_USED | OWNER | PERMISSIONS"
echo "------------------------------------------------"

# Loop through the list using a for loop
for dir in "${DIRECTORIES[@]}"; do
    if [ -d "$dir" ]; then
        # Extract disk space usage for the directory
        SPACE=$(du -sh "$dir" 2>/dev/null | awk '{print $1}')
        
        # Extract owner and permissions using ls -ld
        OWNER=$(ls -ld "$dir" | awk '{print $3}')
        PERMS=$(ls -ld "$dir" | awk '{print $1}')
        
        echo "$dir | $SPACE | $OWNER | $PERMS"
    else
        echo "$dir | NOT_FOUND | N/A | N/A"
    fi
done

