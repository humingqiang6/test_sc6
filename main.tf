# Define a random string for the output filename
resource "random_string" "filename" {
  length  = 8
  special = false
  upper   = false
}

# Example: Output for a public IP (this would typically come from an actual resource like aws_instance)
# For demonstration, I'll use a variable that can be set during apply
variable "public_ip" {
  description = "Public IP address"
  type        = string
  default     = "203.0.113.1"  # Example IP - replace with actual resource reference
}

# Define the output
output "public_ip_address" {
  value = var.public_ip
  description = "Public IP address of the instance"
}

# Optional: Save the IP to a file with random name using local-exec
resource "null_resource" "save_ip" {
  triggers = {
    always_run = "${timestamp()}"
  }

  provisioner "local-exec" {
    command = <<EOT
      echo "${var.public_ip}" > "ip_address_${random_string.filename.result}.txt"
      echo "Public IP saved to: ip_address_${random_string.filename.result}.txt"
    EOT
  }
}

# Random string resource requires the random provider
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}