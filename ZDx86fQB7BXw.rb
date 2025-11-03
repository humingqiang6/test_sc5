# Chef Recipe for Configuring Firewall Rules
#
# This recipe configures firewall rules using the firewall resource in Chef

# Install firewall package if needed
package 'ufw' do
  action :install
  only_if { platform_family?('debian', 'ubuntu') }
end

package 'firewalld' do
  action :install
  only_if { platform_family?('rhel', 'fedora') }
end

# Enable firewall service
service 'ufw' do
  action [:enable, :start]
  only_if { platform_family?('debian', 'ubuntu') }
end

service 'firewalld' do
  action [:enable, :start]
  only_if { platform_family?('rhel', 'fedora') }
end

# Allow SSH connections (important to not lock yourself out)
firewall_rule 'ssh' do
  port 22
  protocol 'tcp'
  direction 'in'
  action 'allow'
end

# Allow HTTP connections
firewall_rule 'http' do
  port 80
  protocol 'tcp'
  direction 'in'
  action 'allow'
end

# Allow HTTPS connections
firewall_rule 'https' do
  port 443
  protocol 'tcp'
  direction 'in'
  action 'allow'
end

# Allow specific application ports
firewall_rule 'app_port_3000' do
  port 3000
  protocol 'tcp'
  direction 'in'
  action 'allow'
end

# Allow loopback connections (important for local services)
firewall_rule 'allow_loopback' do
  interface 'lo'
  direction 'in'
  action 'allow'
end

# Allow established connections
firewall_rule 'allow_established' do
  connection_state ['RELATED', 'ESTABLISHED']
  direction 'in'
  action 'allow'
end

# Default policy: deny all other incoming connections
firewall_rule 'default_deny_in' do
  direction 'in'
  action 'deny'
end

# Allow all outgoing connections (usually desired)
firewall_rule 'default_allow_out' do
  direction 'out'
  action 'allow'
end