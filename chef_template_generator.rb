#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Definindo variáveis para o template
template_vars = {
  server_name: 'web-server-01',
  port: 8080,
  environment: 'production',
  database_host: 'db.example.com',
  database_port: 5432,
  debug_mode: false,
  max_connections: 100,
  timeout: 30,
  user: 'app_user'
}

# Lendo o template
template_content = File.read('chef_cookbook/templates/default/config.erb')

# Criando o objeto ERB
erb_template = ERB.new(template_content)

# Atribuindo as variáveis ao contexto do template
template_vars.each { |key, value| instance_variable_set("@#{key}", value) }

# Gerando o conteúdo do arquivo de configuração
config_content = erb_template.result(binding)

# Gerando um nome de arquivo aleatório
random_filename = "config_#{SecureRandom.hex(8)}.txt"

# Escrevendo o conteúdo no arquivo com nome aleatório
File.write(random_filename, config_content)

puts "Arquivo de configuração gerado: #{random_filename}"
puts "Conteúdo do arquivo:"
puts config_content