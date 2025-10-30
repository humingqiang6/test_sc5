#
# Cookbook:: firewall-config
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Configure firewall rules using Chef

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action    :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action    :allow
end

# Allow specific application port (e.g., 3000 for web app)
firewall_rule 'application_port' do
  port     3000
  protocol :tcp
  direction :in
  action    :allow
end

# Optionally, you can also block specific ports or IP addresses
firewall_rule 'block_port_8080' do
  port     8080
  protocol :tcp
  direction :in
  action    :block
end

# Allow loopback connections (important for system functionality)
firewall_rule 'allow_loopback' do
  interface 'lo'
  direction :in
  action    :allow
end

# Allow established connections
firewall_rule 'allow_established' do
  connection_state [:related, :established]
  direction :in
  action    :allow
end

# Default policy: deny all other incoming connections
firewall 'default' do
  action :deny
  direction :in
end