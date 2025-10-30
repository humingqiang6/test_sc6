#!/bin/bash

# Script to save a public IP to a file with a random name
# This is an alternative approach that doesn't require a full Terraform infrastructure

# Generate a random string for the filename
RANDOM_STRING=$(openssl rand -hex 4)

# Get the public IP (in a real scenario, this would come from Terraform output)
# For this example, I'll use a placeholder IP
PUBLIC_IP="203.0.113.1"

# Save the IP to a file with the random name
echo "$PUBLIC_IP" > "public_ip_${RANDOM_STRING}.txt"

echo "Public IP ($PUBLIC_IP) saved to: public_ip_${RANDOM_STRING}.txt"

# If you have an actual Terraform setup, you would use:
# terraform init
# terraform apply -auto-approve
# PUBLIC_IP=$(terraform output -raw public_ip_address)
# echo "$PUBLIC_IP" > "public_ip_$(openssl rand -hex 4).txt"