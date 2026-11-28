# Puppet manifest to configure SSH client to use ~/.ssh/school and disable password auth

include stdlib

file { "${facts['identity']['user'] ? { 'root' => '/root', default => "/home/${facts['identity']['user']}" }}/.ssh":
  ensure => directory,
  mode   => '0700',
}

file { "${facts['identity']['user'] ? { 'root' => '/root', default => "/home/${facts['identity']['user']}" }}/.ssh/config":
  ensure => file,
  mode   => '0600',
}

file_line { 'Turn off passwd auth':
  ensure => present,
  path   => "${facts['identity']['user'] ? { 'root' => '/root', default => "/home/${facts['identity']['user']}" }}/.ssh/config",
  line   => '    PasswordAuthentication no',
  match  => '^\s*#?\s*PasswordAuthentication',
}

file_line { 'Declare identity file':
  ensure => present,
  path   => "${facts['identity']['user'] ? { 'root' => '/root', default => "/home/${facts['identity']['user']}" }}/.ssh/config",
  line   => '    IdentityFile ~/.ssh/school',
  match  => '^\s*#?\s*IdentityFile',
}

