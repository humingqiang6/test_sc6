# Recipe for installing a package using Chef

# Install the 'curl' package
package 'curl' do
  action :install
end

# Example of installing a specific package, you can change 'curl' to any package name
# This recipe can be used in a Chef cookbook