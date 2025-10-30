# Chef recipe to install a package
#
# This recipe installs the curl package as an example

package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git].each do |pkg|
  package pkg do
    action :install
  end
end