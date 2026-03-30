

#!/bin/bash

# --- Variables ---
USER_NAME=$(whoami)
HOME_DIR=$HOME
OS_NAME=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d'=' -f2 | tr -d '"')
KERNEL_VER=$(uname -r)
UPTIME_INFO=$(uptime -p)
CURRENT_TIME=$(date "+%Y-%m-%d %H:%M:%S")

# --- Output Formatting ---
echo "=========================================="
echo "    LINUX SYSTEM WELCOME SCREEN"
echo "=========================================="
echo "Current Date/Time : $CURRENT_TIME"
echo "System Uptime     : $UPTIME_INFO"
echo "------------------------------------------"
echo "OS Distribution   : $OS_NAME"
echo "Kernel Version    : $KERNEL_VER"
echo "------------------------------------------"
echo "Logged-in User    : $USER_NAME"
echo "Home Directory    : $HOME_DIR"
echo "------------------------------------------"
echo "License Info      : This operating system is 
primarily covered by the GNU General Public 
License (GPL), ensuring your freedom to study, 
share, and modify the softwear."
echo "=========================================="

