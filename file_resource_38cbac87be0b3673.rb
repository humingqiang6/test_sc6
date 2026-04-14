#
# Cookbook Name:: file_manager
# Resource Name:: file_resource
#
# Custom resource para gestionar archivos en Chef

provides :file_resource

property :path, String, name_property: true
property :content, String
property :source, String
property :cookbook, String, default: 'file_manager'
property :mode, String, default: '0644'
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :action_type, Symbol, equal_to: [:create, :delete, :touch], default: :create
property :backup, Integer, default: 5
property :sensitive, [true, false], default: false

action :manage do
  case new_resource.action_type
  when :create
    if new_resource.source
      cookbook_file new_resource.path do
        source new_resource.source
        cookbook new_resource.cookbook
        mode new_resource.mode
        owner new_resource.owner
        group new_resource.group
        backup new_resource.backup
        sensitive new_resource.sensitive
        action :create
      end
    elsif new_resource.content
      file new_resource.path do
        content new_resource.content
        mode new_resource.mode
        owner new_resource.owner
        group new_resource.group
        backup new_resource.backup
        sensitive new_resource.sensitive
        action :create
      end
    else
      touch new_resource.path do
        mode new_resource.mode
        owner new_resource.owner
        group new_resource.group
      end
    end

  when :delete
    file new_resource.path do
      action :delete
    end

  when :touch
    execute "touch #{new_resource.path}" do
      not_if { ::File.exist?(new_resource.path) }
    end
  end
end

action_class do
  def validate_path
    raise Chef::Exceptions::ValidationFailed, "Path must be absolute" unless new_resource.path.start_with?('/')
  end
end
