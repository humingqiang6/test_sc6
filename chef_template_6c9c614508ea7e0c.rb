# Chef Template Recipe for Configuration Files
#
# This recipe demonstrates how to use Chef templates to generate
# configuration files dynamically.

default['myapp']['config']['port'] = 8080
default['myapp']['config']['host'] = 'localhost'
default['myapp']['config']['max_connections'] = 100
default['myapp']['config']['timeout'] = 30
default['myapp']['config']['log_level'] = 'info'

template '/etc/myapp/app.conf' do
  source 'app.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    port: node['myapp']['config']['port'],
    host: node['myapp']['config']['host'],
    max_connections: node['myapp']['config']['max_connections'],
    timeout: node['myapp']['config']['timeout'],
    log_level: node['myapp']['config']['log_level']
  )
  action :create
end

template '/etc/myapp/database.yml' do
  source 'database.yml.erb'
  owner 'root'
  group 'root'
  mode '0640'
  variables(
    db_host: node['myapp']['config']['host'],
    db_port: node['myapp']['config']['port'],
    db_name: 'myapp_production',
    db_pool: node['myapp']['config']['max_connections']
  )
  action :create
end

template '/etc/myapp/logging.conf' do
  source 'logging.conf.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    log_level: node['myapp']['config']['log_level'],
    log_path: '/var/log/myapp',
    max_size: '100MB',
    backup_count: 5
  )
  action :create
end
