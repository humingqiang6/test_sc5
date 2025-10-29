# Puppet class for network configuration
class network_config {
  # Define network interface parameters
  $interface_name = 'eth0'
  $ip_address = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_ip']
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['net-tools'],
    notify  => Exec['restart_network'],
  }
  
  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }
  
  package { 'network-manager':
    ensure => installed,
  }
  
  # Execute command to restart network
  exec { 'restart_network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }
  
  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('network_config/resolv.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
  
  # Set hostname
  file { '/etc/hostname':
    ensure  => file,
    content => $facts['hostname'],
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define a network interface resource type
define network_interface(
  String $ipaddress,
  String $netmask = '255.255.255.0',
  Boolean $enable = true
) {
  $state = $enable ? { true => 'up', false => 'down' }
  
  # Create interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => inline_template("
# Interface configuration for <%= @name %>
auto <%= @name %>
iface <%= @name %> inet static
    address <%= @ipaddress %>
    netmask <%= @netmask %>
"),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}