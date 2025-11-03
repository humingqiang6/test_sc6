# Variáveis em Terraform para entrada de usuário

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-instancia"
}

variable "instance_type" {
  description = "Tipo da instância"
  type        = string
  default     = "t2.micro"
}

variable "region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "ID da imagem AMI"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  default     = "meu-chave"
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Bloco CIDR da sub-rede"
  type        = string
  default     = "10.0.1.0/24"
}

variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}