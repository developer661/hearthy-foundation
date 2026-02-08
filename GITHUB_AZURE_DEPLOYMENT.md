# GitHub to Azure Web App Deployment Guide

This guide walks you through deploying your Hearthy Foundation app from GitHub to Azure Web App with automatic CI/CD.

## Step 1: Create Azure Web App

1. Go to [Azure Portal](https://portal.azure.com)
2. Click **"Create a resource"** → **"Web App"**
3. Fill in the details:
   - **Subscription**: Select your subscription
   - **Resource Group**: Create new (e.g., `hearthy-foundation-rg`)
   - **Name**: Choose a unique name (e.g., `hearthy-foundation`)
   - **Publish**: Select **Code**
   - **Runtime stack**: Select **Node 18 LTS**
   - **Operating System**: **Windows** or **Linux** (Windows recommended for web.config support)
   - **Region**: Select your preferred region
   - **Pricing plan**: Select a plan (Free F1 or Basic B1 recommended)
4. Click **"Review + Create"** → **"Create"**
5. Wait for deployment to complete

## Step 2: Get Azure Publish Profile

1. Go to your newly created Web App in Azure Portal
2. Click **"Get publish profile"** at the top (download icon)
3. Save the downloaded `.PublishSettings` file
4. Open the file in a text editor and copy its entire contents

## Step 3: Push Code to GitHub

1. **Create a new GitHub repository** at [github.com/new](https://github.com/new)
   - Name it (e.g., `hearthy-foundation`)
   - Make it Public or Private
   - Don't initialize with README (since you already have code)

2. **Push your code to GitHub**:
   ```bash
   # If not already initialized
   git init

   # Add all files
   git add .

   # Commit
   git commit -m "Initial commit - Hearthy Foundation platform"

   # Add remote (replace with your repo URL)
   git remote add origin https://github.com/YOUR_USERNAME/hearthy-foundation.git

   # Push to GitHub
   git branch -M main
   git push -u origin main
   ```

## Step 4: Configure GitHub Secrets

1. Go to your GitHub repository
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **"New repository secret"** and add the following secrets:

   **Secret 1: AZURE_WEBAPP_PUBLISH_PROFILE**
   - Name: `AZURE_WEBAPP_PUBLISH_PROFILE`
   - Value: Paste the entire contents of the `.PublishSettings` file you downloaded

   **Secret 2: AZURE_WEBAPP_NAME**
   - Name: `AZURE_WEBAPP_NAME`
   - Value: Your Azure Web App name (e.g., `hearthy-foundation`)

   **Secret 3: VITE_SUPABASE_URL**
   - Name: `VITE_SUPABASE_URL`
   - Value: `https://yhylsgjttmlzinodixmb.supabase.co`

   **Secret 4: VITE_SUPABASE_ANON_KEY**
   - Name: `VITE_SUPABASE_ANON_KEY`
   - Value: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InloeWxzZ2p0dG1semlub2RpeG1iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA1NTI5NjUsImV4cCI6MjA4NjEyODk2NX0.8dax5htQg8pu09CJJxM41PjHH2BMyUJv36FH03tpSpE`

## Step 5: Trigger Deployment

The GitHub Actions workflow is already set up in `.github/workflows/azure-deploy.yml`.

To trigger deployment:

**Option 1: Push to main branch**
```bash
git add .
git commit -m "Deploy to Azure"
git push origin main
```

**Option 2: Manual trigger**
1. Go to your GitHub repository
2. Click **Actions** tab
3. Select **"Build and Deploy to Azure Web App"** workflow
4. Click **"Run workflow"** → **"Run workflow"**

## Step 6: Monitor Deployment

1. Go to the **Actions** tab in your GitHub repository
2. Click on the running workflow
3. Watch the build and deployment progress
4. Once complete, your app will be live at: `https://your-app-name.azurewebsites.net`

## Step 7: Verify Deployment

1. Visit your app URL: `https://your-app-name.azurewebsites.net`
2. Test the functionality
3. Verify Supabase connection is working

## Troubleshooting

### Build fails
- Check that all secrets are correctly set in GitHub
- Verify the secret values don't have extra spaces or characters

### Deployment fails
- Ensure the Azure Web App name matches the secret
- Verify the publish profile is correctly copied (entire XML content)
- Check Azure Web App is running in Azure Portal

### App loads but features don't work
- Verify Supabase environment variables are set correctly
- Check browser console for errors
- Verify Supabase project is active

### Routing issues (404 on refresh)
- Ensure `web.config` is in the `dist` folder
- Use Windows as OS for Azure Web App (better web.config support)

## What Happens on Each Push

1. Code is pushed to the `main` branch
2. GitHub Actions automatically:
   - Checks out the code
   - Installs Node.js 18
   - Installs dependencies
   - Builds the React app with environment variables
   - Copies web.config to dist folder
   - Deploys to Azure Web App

## Future Updates

To update your app:
1. Make changes to your code
2. Commit and push to GitHub
3. GitHub Actions will automatically build and deploy

```bash
git add .
git commit -m "Updated feature XYZ"
git push origin main
```

## Cost Considerations

- **Free Tier (F1)**: Free but limited resources, may sleep after inactivity
- **Basic Tier (B1)**: ~$13/month, always on, better performance
- **Standard Tier (S1)**: ~$70/month, production-ready with scaling

## Next Steps

1. **Custom Domain**: Add your custom domain in Azure Portal → Custom domains
2. **SSL Certificate**: Enable HTTPS (automatic with Azure)
3. **Monitoring**: Set up Application Insights for monitoring
4. **Scaling**: Configure auto-scaling based on traffic

---

## Quick Reference

**Your Azure Web App URL**: `https://your-app-name.azurewebsites.net`

**GitHub Actions Workflow**: `.github/workflows/azure-deploy.yml`

**Required GitHub Secrets**:
- `AZURE_WEBAPP_PUBLISH_PROFILE`
- `AZURE_WEBAPP_NAME`
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
