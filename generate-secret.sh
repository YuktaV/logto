#!/bin/bash

# Generate and set SECRET_VAULT_KEK for Logto

echo "Generating SECRET_VAULT_KEK..."

# Generate a 32-byte base64 key
SECRET_VAULT_KEK=$(openssl rand -base64 32)

echo "Generated key: $SECRET_VAULT_KEK"

# Set the secret in Railway (uncomment when ready to use)
# railway variables set SECRET_VAULT_KEK="$SECRET_VAULT_KEK"

echo "✅ SECRET_VAULT_KEK generated successfully!"
echo "To set it in Railway, run:"
echo "railway variables set SECRET_VAULT_KEK=\"$SECRET_VAULT_KEK\""