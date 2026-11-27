#!/usr/bin/env bash
#  displays the contents of school public key file

# stop executing when a command fails
set -e

key_path="$HOME/.ssh/school.pub"
cat "$key_path"

echo "REMINDER: Send ONLY this public key. Never share your private key."

