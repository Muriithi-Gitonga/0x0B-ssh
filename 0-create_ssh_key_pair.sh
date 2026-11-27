#!/usr/bin/env bash
# create ssh key pair with type, name, size and passphrase specified

# make the dir if it doesn't exist
mkdir -p ~/.ssh

#define type, name, strength, passphrase
key_type="rsa"
key_name="school"
key_strength=4096
key_path="$HOME/.ssh/$key_name"
passphrase="betty"

ssh-keygen -t "$key_type" -b "$key_strength" -f "$key_path" -N "$passphrase"

echo "School RSA key created"
echo "private key: $key_path"
echo "private key: $key_path.pub"

