# Chef recipe to create a user

user 'newuser' do
  comment 'New User'
  uid '1234'
  gid '1234'
  shell '/bin/bash'
  home '/home/newuser'
  manage_home true
  password '$6$rounds=5000$somesalt$hashedpasswordhere'
  action :create
end
