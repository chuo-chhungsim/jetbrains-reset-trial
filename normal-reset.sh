#!/bin/bash

# Define log file for debugging
LOGFILE="$HOME/jetbrains_reset.log"

# Redirect output to log file
exec >> "$LOGFILE" 2>&1

# Log start of execution
echo "[$(date)] Starting JetBrains trial reset"

# List of JetBrains products
for product in IntelliJIdea WebStorm DataGrip PhpStorm CLion PyCharm GoLand RubyMine; do
    echo "[+] Resetting trial period for $product"
    echo "[+] Removing Evaluation Key..."
    if ! rm -rf ~/.config/$product*/eval ~/.config/JetBrains/$product*/eval 2> /dev/null; then
        echo "[$(date)] Warning: Failed to remove evaluation keys for $product"
    fi
    echo "[+] Removing all evlsprt properties in options.xml..."
    if ! sed -i 's/evlsprt//' ~/.config/$product*/options/other.xml ~/.config/JetBrains/$product*/options/other.xml 2> /dev/null; then
        echo "[$(date)] Warning: Failed to modify options.xml for $product"
    fi
    echo
done

echo "[+] Removing userPrefs files..."
if ! rm -rf ~/.java/.userPrefs 2> /dev/null; then
    echo "[$(date)] Warning: Failed to remove userPrefs files"
fi

# Log completion
echo "[$(date)] JetBrains trial reset completed"