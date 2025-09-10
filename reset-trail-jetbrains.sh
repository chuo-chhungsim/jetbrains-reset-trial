#!/bin/bash

STAMP="$HOME/.jetbrains_reset_timestamp"

# Check if STAMP file exists and is less than 25 days old
if [[ -f "$STAMP" && $(find "$STAMP" -mtime -25) ]]; then
    exit 0  # Too soon, exit silently
fi

# Your original reset script here...
for product in IntelliJIdea WebStorm DataGrip PhpStorm CLion PyCharm GoLand RubyMine; do
    echo "[+] Resetting trial period for $product"
    echo "[+] Removing Evaluation Key..."
    rm -rf ~/.config/$product*/eval 2> /dev/null
    rm -rf ~/.config/JetBrains/$product*/eval 2> /dev/null
    echo "[+] Removing all evlsprt properties in options.xml..."
    sed -i 's/evlsprt//' ~/.config/$product*/options/other.xml 2> /dev/null
    sed -i 's/evlsprt//' ~/.config/JetBrains/$product*/options/other.xml 2> /dev/null
    echo
done

echo "Removing userPrefs files..."
rm -rf ~/.java/.userPrefs 2> /dev/null

# Update timestamp
touch "$STAMP"

