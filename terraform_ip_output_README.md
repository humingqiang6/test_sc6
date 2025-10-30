# Terraform Public IP Output

This configuration demonstrates how to define an output for a public IP address in Terraform and save it to a file with a random name.

## Files

- `main.tf` - The main Terraform configuration
- `save_ip_to_random_file.sh` - A script that demonstrates the concept without requiring a full infrastructure

## Usage

### Using the Terraform configuration:

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Apply the configuration:
   ```bash
   terraform apply -auto-approve
   ```

3. The public IP will be output and saved to a file with a random name.

### Using the shell script:

1. Make the script executable:
   ```bash
   chmod +x save_ip_to_random_file.sh
   ```

2. Run the script:
   ```bash
   ./save_ip_to_random_file.sh
   ```

## Terraform Configuration Details

The `main.tf` file includes:
- A variable `public_ip` that can be set to the actual public IP
- An output definition `public_ip_address` that shows the IP
- A random string generator for creating random filenames
- A null resource with local-exec provisioner to save the IP to a file with random name

In a real-world scenario, the `public_ip` variable would be replaced with an actual resource attribute, such as `aws_instance.web.public_ip`.