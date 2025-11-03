# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $::networking['interfaces'].keys[0] || 'eth0'
  $ipaddress = $::ipaddress
  $netmask = $::netmask
  $gateway = $::networking['routes']['0.0.0.0/0']['network'] || '192.168.1.1'
  $dns_servers = $::resolv_conf::nameservers || ['8.8.8.8', '8.8.4.4']

  # Manage network interface configuration
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Exec['restart_networking'],
  }

  # Restart networking service after changes
  exec { 'restart_networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['hostname']}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Exec['set_hostname'],
  }

  exec { 'set_hostname':
    command     => "/bin/hostname ${facts['hostname']}",
    refreshonly => true,
  }
}

# Alternative class with more specific network configuration
class puppet_network_config (
  String $interface = 'eth0',
  String $ipaddress = '192.168.1.100',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $hostname = 'puppet-client',
) {
  # Network interface configuration using network module pattern
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    content => "TYPE=Ethernet
BOOTPROTO=static
NAME=${interface}
DEVICE=${interface}
ONBOOT=yes
IPADDR=${ipaddress}
NETMASK=${netmask}
GATEWAY=${gateway}
DNS1=${dns_servers[0]}
${if dns_servers.length > 1 { "DNS2=${dns_servers[1]}" } else { "" }}
",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Service['network'],
  }

  # Ensure network service is running
  service { 'network':
    ensure  => running,
    enable  => true,
    require => File["/etc/sysconfig/network-scripts/ifcfg-${interface}"],
  }

  # Configure system hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  exec { 'set_system_hostname':
    command => "/bin/hostnamectl set-hostname ${hostname}",
    onlyif  => "/bin/hostname | /bin/grep -v ${hostname}",
    require => File['/etc/hostname'],
  }
}