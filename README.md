# Logto Authentication Service

Production deployment of Logto authentication service on Railway with Cloudflare integration.

## 🚀 Quick Deploy

1. **Railway Setup**:
   - Connect this repository to Railway
   - Add PostgreSQL database
   - Deploy the Logto service

2. **Environment Variables**:
   ```bash
   DB_URL=${{Postgres.DATABASE_URL}}
   ENDPOINT=https://auth.boyar.app
   ADMIN_ENDPOINT=https://auth-admin.boyar.app
   PORT=3001
   ADMIN_PORT=3002
   TRUST_PROXY_HEADER=1
   SECRET_VAULT_KEK=<generated-32-byte-base64-key>
   ```

3. **Custom Domains**:
   - Port 3001 → `auth.boyar.app`
   - Port 3002 → `auth-admin.boyar.app`

## 📁 Project Structure

- `Dockerfile` - Container configuration
- `railway.toml` - Railway deployment settings
- `railway.json` - Project configuration
- `.railwayignore` - Files to exclude from deployment

## 🔐 Security

- Uses official Logto Docker image
- Encrypted vault with generated SECRET_VAULT_KEK
- Proxy headers trusted for Railway environment
- PostgreSQL database with secure connection

## 🌐 Access Points

- **Admin Console**: https://auth-admin.boyar.app
- **Authentication API**: https://auth.boyar.app