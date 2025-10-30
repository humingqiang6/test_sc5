# Chef Recipe to Configure Firewall Rules
#
# This recipe configures basic firewall rules using the iptables or ufw resources
# depending on the platform.

# For systems using iptables
case node['platform_family']
when 'debian', 'ubuntu'
  # Using ufw (Uncomplicated Firewall) for Ubuntu/Debian systems
  package 'ufw' do
    action :install
  end

  # Enable ufw
  execute 'enable-ufw' do
    command 'ufw --force enable'
    not_if 'ufw status | grep -q "Status: active"'
    action :run
  end

  # Allow SSH connections
  execute 'allow-ssh' do
    command 'ufw allow ssh'
    not_if 'ufw status | grep -q "22/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTP connections
  execute 'allow-http' do
    command 'ufw allow http'
    not_if 'ufw status | grep -q "80/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTPS connections
  execute 'allow-https' do
    command 'ufw allow https'
    not_if 'ufw status | grep -q "443/tcp.*ALLOW"'
    action :run
  end

  # Allow specific port (example: 8080)
  execute 'allow-custom-port' do
    command 'ufw allow 8080'
    not_if 'ufw status | grep -q "8080/tcp.*ALLOW"'
    action :run
  end

  # Deny all other incoming connections by default
  execute 'default-deny-incoming' do
    command 'ufw default deny incoming'
    action :run
  end

  # Allow all outgoing connections by default
  execute 'default-allow-outgoing' do
    command 'ufw default allow outgoing'
    action :run
  end

when 'rhel', 'fedora', 'suse'
  # Using iptables for RHEL/Fedora/SUSE systems
  package 'iptables-services' do
    action :install
  end

  # Enable iptables service
  service 'iptables' do
    action [:enable, :start]
    supports :status => true, :restart => true, :reload => true
  end

  # Allow SSH connections
  execute 'allow-ssh-iptables' do
    command 'iptables -A INPUT -p tcp --dport 22 -j ACCEPT'
    not_if 'iptables -C INPUT -p tcp --dport 22 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow HTTP connections
  execute 'allow-http-iptables' do
    command 'iptables -A INPUT -p tcp --dport 80 -j ACCEPT'
    not_if 'iptables -C INPUT -p tcp --dport 80 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow HTTPS connections
  execute 'allow-https-iptables' do
    command 'iptables -A INPUT -p tcp --dport 443 -j ACCEPT'
    not_if 'iptables -C INPUT -p tcp --dport 443 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow specific port (example: 8080)
  execute 'allow-custom-port-iptables' do
    command 'iptables -A INPUT -p tcp --dport 8080 -j ACCEPT'
    not_if 'iptables -C INPUT -p tcp --dport 8080 -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow loopback connections
  execute 'allow-loopback-iptables' do
    command 'iptables -A INPUT -i lo -j ACCEPT'
    not_if 'iptables -C INPUT -i lo -j ACCEPT 2>/dev/null'
    action :run
  end

  # Allow established connections
  execute 'allow-established-iptables' do
    command 'iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT'
    not_if 'iptables -C INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null'
    action :run
  end

  # Set default policy to drop incoming connections
  execute 'default-drop-incoming' do
    command 'iptables -P INPUT DROP'
    action :run
  end

  # Save iptables rules
  execute 'save-iptables-rules' do
    command 'service iptables save'
    action :run
  end
end

# Example of allowing specific IP addresses
# execute 'allow-specific-ip' do
#   command 'ufw allow from 192.168.1.100'
#   action :run
# end

# Log the firewall status
execute 'log-firewall-status' do
  command 'ufw status verbose > /tmp/firewall_status.log'
  only_if { platform?('ubuntu', 'debian') }
  action :run
end

execute 'log-iptables-status' do
  command 'iptables -L -n -v > /tmp/iptables_status.log'
  only_if { platform?('redhat', 'centos', 'fedora', 'scientific', 'amazon', 'oracle') }
  action :run
end