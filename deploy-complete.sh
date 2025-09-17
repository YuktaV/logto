#!/bin/bash

# Complete Logto Deployment Script

set -e  # Exit on any error

echo "🚀 Starting complete Logto deployment..."

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null
then
    echo "❌ Railway CLI could not be found. Please install it first:"
    echo "curl -fsSL https://railway.app/cli.sh | sh"
    exit 1
fi

# Check if openssl is installed (for secret generation)
if ! command -v openssl &> /dev/null
then
    echo "❌ openssl could not be found. Please install it first."
    exit 1
fi

# Create and navigate to project directory
mkdir -p logto-deployment
cd logto-deployment

echo "📁 Created deployment directory"

# Initialize Railway project
echo "🔧 Initializing Railway project..."
railway init --name "logto-auth"

# Create railway.json configuration
cat > railway.json << 'EOF'
{
  "$schema": "https://railway.app/railway.schema.json",
  "project": {
    "name": "logto-auth"
  },
  "services": {
    "logto": {
      "image": "ghcr.io/logto-io/logto:latest",
      "port": 3001,
      "adminPort": 3002,
      "environments": {
        "production": {
          "variables": {
            "DB_URL": "${{ Postgres.connectionUrl }}",
            "ENDPOINT": "https://auth.boyar.app",
            "ADMIN_ENDPOINT": "https://auth-admin.boyar.app",
            "PORT": "3001",
            "ADMIN_PORT": "3002",
            "TRUST_PROXY_HEADER": "1"
          }
        }
      }
    }
  },
  "databases": {
    "Postgres": {
      "engine": "postgresql"
    }
  }
}
EOF

echo "📄 Created Railway configuration"

# Deploy to Railway
echo "🚢 Deploying to Railway..."
railway up

# Generate SECRET_VAULT_KEK
echo "🔐 Generating encryption key..."
SECRET_VAULT_KEK=$(openssl rand -base64 32)

# Set the secret in Railway
echo "🔑 Setting SECRET_VAULT_KEK..."
railway variables set SECRET_VAULT_KEK="$SECRET_VAULT_KEK"

echo "✅ Deployment initiated successfully!"
echo "📋 Next steps:"
echo "1. Add custom domains in Railway dashboard:"
echo "   - auth.boyar.app → Port 3001"
echo "   - auth-admin.boyar.app → Port 3002"
echo "2. Configure Cloudflare DNS with CNAME records pointing to Railway domains"
echo "3. Access admin console at https://auth-admin.boyar.app after domain propagation"
echo ""
echo "Your SECRET_VAULT_KEK (save this securely): $SECRET_VAULT_KEK"