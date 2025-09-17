# Step 3: Set up OIDC Applications for Client Apps

After successfully deploying Logto and accessing the admin console, you'll need to create OIDC applications for each of your client applications.

## Creating a New Application

1. Log in to the Logto admin console at https://auth-admin.boyar.app

2. In the left sidebar, click on "Applications"

3. Click the "Create Application" button

4. Choose the appropriate application type:
   - Traditional web app (for server-side rendered applications)
   - Single page app (for client-side JavaScript applications)
   - Native app (for mobile/desktop applications)
   - Machine-to-machine app (for APIs and services)

## Configuring Application Settings

For each application, you'll need to configure the following settings:

### Basic Information
- Application name: A descriptive name for your application
- Description: Optional description

### Authentication Settings
- Redirect URIs: Add the callback URLs for your application
  Example: https://yourapp.com/callback
  
- Post sign-out redirect URIs: Where users should be redirected after logout
  Example: https://yourapp.com/logout
  
- CORS allowed origins: For SPAs, add the origins that will make requests to Logto
  Example: https://yourapp.com

### Advanced Settings
- Refresh token: Enable if your application needs to refresh access tokens
- JWT token: Configure token expiration settings if needed

## Example Configurations

### Next.js Application
- Type: Single Page App
- Redirect URIs: 
  - http://localhost:3000/api/auth/callback/logto
  - https://yourdomain.com/api/auth/callback/logto
- Post sign-out redirect URIs:
  - http://localhost:3000
  - https://yourdomain.com
- CORS allowed origins:
  - http://localhost:3000
  - https://yourdomain.com

### Backend API
- Type: Machine-to-Machine App
- No redirect URIs needed
- Will generate a Client ID and Client Secret for API authentication

## Obtaining Credentials

After creating an application, Logto will provide:
- Client ID (public identifier)
- Client Secret (keep this secure)

These credentials will be used in your application's authentication configuration.

## Application Integration

Each application will use these endpoints:
- Issuer: https://auth.boyar.app/oidc
- Authorization endpoint: https://auth.boyar.app/oidc/auth
- Token endpoint: https://auth.boyar.app/oidc/token
- User info endpoint: https://auth.boyar.app/oidc/me
- JWKS endpoint: https://auth.boyar.app/oidc/jwks
- Discovery URL: https://auth.boyar.app/.well-known/openid-configuration