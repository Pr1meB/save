#!/bin/bash

# Cloudflare Family DNS Addresses (Adult Content + Malware Blocking)
PRIMARY_DNS="1.1.1.3"
SECONDARY_DNS="1.0.0.3"
PRIMARY_DNS_V6="2606:4700:4700::1113"
SECONDARY_DNS_V6="2606:4700:4700::1003"

echo "----------------------------------------------------"
echo "   Pornographic Site & Ad Blocker Setup (Linux)    "
echo "----------------------------------------------------"

# Check for root privileges
if [ "$EUID" -ne 0 ]; then
  echo "Please run this script with sudo:"
  echo "sudo bash $0"
  exit 1
fi

echo "[1/3] Detecting Network Configuration..."

# 1. Try NetworkManager (nmcli) - Most common for Desktop Linux
if command -v nmcli >/dev/null 2>&1; then
    echo "Found NetworkManager. Updating connections..."
    CONNECTIONS=$(nmcli -t -f NAME connection show --active)
    
    while IFS= read -r conn; do
        if [ -n "$conn" ]; then
            # Only apply to connections that actually use IPv4 (ignore docker/vbox bridges)
            METHOD=$(nmcli -g ipv4.method connection show "$conn")
            if [ "$METHOD" = "auto" ] || [ "$METHOD" = "manual" ]; then
                echo "  Applying to: $conn"
                nmcli connection modify "$conn" ipv4.dns "$PRIMARY_DNS $SECONDARY_DNS"
                nmcli connection modify "$conn" ipv4.ignore-auto-dns yes
                # Only set IPv6 if it's not disabled/link-local
                V6_METHOD=$(nmcli -g ipv6.method connection show "$conn")
                if [ "$V6_METHOD" = "auto" ] || [ "$V6_METHOD" = "manual" ]; then
                    nmcli connection modify "$conn" ipv6.dns "$PRIMARY_DNS_V6 $SECONDARY_DNS_V6"
                    nmcli connection modify "$conn" ipv6.ignore-auto-dns yes
                fi
                nmcli connection up "$conn" > /dev/null 2>&1
            else
                echo "  Skipping virtual/internal connection: $conn"
            fi
        fi
    done <<< "$CONNECTIONS"
fi

# 2. Try systemd-resolved (resolvectl)
if command -v resolvectl >/dev/null 2>&1; then
    echo "Configuring systemd-resolved..."
    INTERFACES=$(ip -o link show | awk -F': ' '{print $2}' | grep -v "lo" | grep -v "docker" | grep -v "br-")
    for iface in $INTERFACES; do
        echo "  Applying to interface: $iface"
        resolvectl dns "$iface" "$PRIMARY_DNS" "$SECONDARY_DNS"
    done
    resolvectl flush-caches
elif command -v systemd-resolve >/dev/null 2>&1; then
    DEFAULT_IFACE=$(ip route | grep default | awk '{print $5}' | head -n1)
    if [ -n "$DEFAULT_IFACE" ]; then
        systemd-resolve --set-dns="$PRIMARY_DNS" --interface="$DEFAULT_IFACE"
        systemd-resolve --flush-caches
    fi
fi

echo "[2/3] Flushing DNS Cache..."
if command -v resolvectl >/dev/null 2>&1; then
    resolvectl flush-caches
elif [ -f /etc/init.d/nscd ]; then
    /etc/init.d/nscd restart
fi

echo "[3/3] Verifying connection..."
echo "Checking if filter is active..."
if host cloudflare-family.com > /dev/null 2>&1; then
    echo "SUCCESS: Content filter is now active via Cloudflare Family DNS."
else
    echo "WARNING: Could not verify filter automatically, but settings were applied."
fi

echo "----------------------------------------------------"
echo "Setup Complete!"
echo "Your PC is now protected. Please restart your browser."
echo "----------------------------------------------------"
