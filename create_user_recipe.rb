# Chef recipe to create a user

# Create a user with specified attributes
user 'demo_user' do
  comment 'Demo User'
  uid 1001
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashed$passwd'  # This is a placeholder hash
  action [:create, :manage]
end

# Ensure the user's home directory exists
directory '/home/demo_user' do
  owner 'demo_user'
  group 'users'
  mode '0755'
  action :create
  recursive true
end