# Directory
file { 'C:/puppet_hello':
  ensure => directory,
}

# File
file { 'C:/puppet_hello/hello.txt':
  ensure  => file,
  content => "Hello Puppet!\n",
  require => File['C:/puppet_hello'],
}

# Apache package with custom port
package { 'apache-httpd':
  ensure           => installed,
  provider         => chocolatey,
  install_options  => ['--params="/port:8090"'],  # Change port to 8090
}
