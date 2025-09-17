# Step 2: Test Logto Admin Console Access

Once you've completed the Railway deployment with the PostgreSQL database and configured all environment variables, follow these steps to test access to the admin console:

1. Open your browser and navigate to: https://auth-admin.boyar.app

2. You should see the Logto admin console login page

3. If this is your first time accessing it, you'll need to create an initial admin account:
   - Click on "Create admin account"
   - Enter your desired email and password
   - Confirm the password
   - Click "Create"

4. After creating the account, log in with your credentials

5. Verify that the admin console loads correctly and you can navigate through the different sections

6. Check that the HTTPS certificate is valid and working properly

## Troubleshooting

If you encounter issues accessing the admin console:

1. Verify that your domain mappings are correct in Railway:
   - auth-admin.boyar.app should be mapped to port 3002

2. Check that your environment variables are correctly set:
   - ADMIN_ENDPOINT should be set to https://auth-admin.boyar.app

3. Ensure that Cloudflare DNS records are properly configured:
   - CNAME record for auth-admin.boyar.app pointing to your Railway service

4. Confirm that the Railway service is running and healthy