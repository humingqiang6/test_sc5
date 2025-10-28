# Recipe to install a package using Chef
# This recipe installs the 'curl' package as an example

package 'curl' do
  action :install
end

# You can customize this recipe to install any package you need
# For example, to install multiple packages:
#
# %w[git vim nano].each do |pkg|
#   package pkg do
#     action :install
#   end
# end