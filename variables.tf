# Exemplo de variáveis em Terraform para entrada de usuário

variable "region" {
  description = "A região onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tipo de instância EC2 a ser criada"
  type        = string
  default     = "t2.micro"
}

variable "project_name" {
  description = "Nome do projeto para nomear recursos"
  type        = string
  default     = "meu-projeto"
}

variable "enable_backup" {
  description = "Indica se backups devem ser habilitados"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Mapa de tags a serem aplicadas aos recursos"
  type        = map(string)
  default = {
    Environment = "dev"
    Owner       = "desenvolvedor"
  }
}