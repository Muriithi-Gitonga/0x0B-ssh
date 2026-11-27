#!/usr/bin/env bash
# Connect to a remote server using the school ssh key

set -e

user_name="davidg"
server_ip="144.217.6.26"
key_path="$HOME/.ssh/school"

ssh -i "$key_path" "$user_name@$server_ip"

