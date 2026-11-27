#!/usr/bin/env bash
# COnfigure school ssh configuration

mkdir -p "$HOME/.ssh/"

config_path="$HOME/.ssh/config"

cat >> "$config_path" <<'EOF'
Host *.*.*.*
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
    IdentitiesOnly yes
EOF

echo "SSH client configured successfully."
 
