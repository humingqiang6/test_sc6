#!/usr/bin/env python3

import random
import string
from datetime import datetime

def generate_random_filename():
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"config_{timestamp}_{random_string}.txt"

def render_template(**kwargs):
    """Renderiza o template com as variáveis fornecidas"""
    template = """# Arquivo de configuração gerado pelo Chef
# Template: config.erb

server_name: {server_name}
port: {port}
environment: {environment}
database_host: {database_host}
database_port: {database_port}

# Configurações adicionais
debug_mode: {debug_mode}
max_connections: {max_connections}
timeout: {timeout}

# Usuário do sistema
user: {user}
"""
    return template.format(**kwargs)

# Definindo variáveis para o template
template_vars = {
    'server_name': 'web-server-01',
    'port': 8080,
    'environment': 'production',
    'database_host': 'db.example.com',
    'database_port': 5432,
    'debug_mode': 'true' if False else 'false',  # Convertendo booleano para string
    'max_connections': 100,
    'timeout': 30,
    'user': 'app_user'
}

# Renderizando o template
config_content = render_template(**template_vars)

# Gerando um nome de arquivo aleatório
random_filename = generate_random_filename()

# Escrevendo o conteúdo no arquivo com nome aleatório
with open(random_filename, 'w') as f:
    f.write(config_content)

print(f"Arquivo de configuração gerado: {random_filename}")
print("Conteúdo do arquivo:")
print(config_content)