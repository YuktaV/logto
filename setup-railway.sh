#!/bin/bash

# Railway Logto Setup Script

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null
then
    echo "Railway CLI could not be found. Please install it first:"
    echo "curl -fsSL https://railway.app/cli.sh | sh"
    exit 1
fi

# Create project directory
mkdir -p logto-railway
cd logto-railway

# Initialize Railway project
railway init --name "logto-auth"

# Create the railway.json configuration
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

# Deploy to Railway
echo "Deploying Logto to Railway..."
railway up

echo "Deployment started! Visit your Railway dashboard to monitor progress."