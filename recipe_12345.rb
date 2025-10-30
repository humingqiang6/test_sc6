# Chef Recipe to Install a Package
#
# This recipe installs the 'curl' package on the system

package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end