# Manage school SSH configuration while preserving other hosts

$home_dir = inline_template('<%= Dir.home %>')
$ssh_dir = "${home_dir}/.ssh"
$config_path = "${ssh_dir}/config"

$current_config = file($config_path, '/dev/null')

$school_block = "Host *.*.*.*
    IdentityFile ~/.ssh/school
    PasswordAuthentication no
    KbdInteractiveAuthentication no
    IdentitiesOnly yes
"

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

file { $ssh_dir:
  ensure => directory,
  mode   => '0700',
}

file { $config_path:
  ensure  => file,
  mode    => '0600',
  backup  => '.puppet-bak',
  content => "${prefix}${school_block}",
  require => File[$ssh_dir],
}
