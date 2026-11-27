#!/usr/bin/env bash
# Manage the school SSH configuration without removing other hosts

$config_path = '/Users/tosh/.ssh/config'

$current_config = file($config_path)

$school_block = "Host *.*.*.*
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
    KbdInteractiveAuthentication no
    IdentitiesOnly yes
"

# Remove existing school blocks, including duplicates
$clean_config = regsubst(
  $current_config,
  /(?im)^[ \t]*Host[ \t]+\*\.\*\.\*\.\*[ \t]*(?:#[^\n]*)?(?:\n|\z).*?(?=^[ \t]*(?:Host|Match)[ \t=]|\z)/,
  '',
  'G',
)

$prefix = $clean_config =~ /\n\z/ ? {
  true    => $clean_config,
  default => "${clean_config}\n",
}

file { $config_path:
  ensure  => file,
  mode    => '0600',
  backup  => '.puppet-bak',
  content => "${prefix}${school_block}",
}
