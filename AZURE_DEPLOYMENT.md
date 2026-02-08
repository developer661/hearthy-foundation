# Azure Web App Deployment Guide

## Prerequisites
- Azure account with an active subscription
- Azure CLI installed (optional, for CLI deployment)

## Deployment Options

### Option 1: Deploy via Azure Portal (Recommended for beginners)

1. **Create Azure Web App**
   - Go to [Azure Portal](https://portal.azure.com)
   - Click "Create a resource" → "Web App"
   - Fill in the details:
     - Resource Group: Create new or select existing
     - Name: Choose a unique name (e.g., hearthy-foundation)
     - Publish: **Code**
     - Runtime stack: **Node 18 LTS**
     - Operating System: **Windows** or **Linux**
     - Region: Select your preferred region
   - Click "Review + Create" → "Create"

2. **Configure Environment Variables**
   - Go to your Web App → Configuration → Application settings
   - Add the following variables:
     - `VITE_SUPABASE_URL` = `https://yhylsgjttmlzinodixmb.supabase.co`
     - `VITE_SUPABASE_ANON_KEY` = `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InloeWxzZ2p0dG1semlub2RpeG1iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA1NTI5NjUsImV4cCI6MjA4NjEyODk2NX0.8dax5htQg8pu09CJJxM41PjHH2BMyUJv36FH03tpSpE`
   - Click "Save"

3. **Deploy using ZIP**
   - Zip the `dist` folder contents
   - Go to Web App → Deployment Center
   - Choose "Local Git" or "ZIP Deploy"
   - Upload the zip file

### Option 2: Deploy via GitHub Actions (Recommended for CI/CD)

1. **Push code to GitHub**
   - Create a GitHub repository
   - Push your code to the repository

2. **Set up GitHub Actions**
   - Go to Azure Portal → Your Web App → Deployment Center
   - Select "GitHub" as source
   - Authorize and select your repository
   - Azure will automatically create a GitHub Actions workflow

3. **Add Secrets to GitHub**
   - Go to your GitHub repository → Settings → Secrets and variables → Actions
   - Add the following secrets:
     - `VITE_SUPABASE_URL`
     - `VITE_SUPABASE_ANON_KEY`

### Option 3: Deploy via Azure CLI

```bash
# Login to Azure
az login

# Create resource group
az group create --name hearthy-foundation-rg --location eastus

# Create App Service plan
az appservice plan create --name hearthy-foundation-plan --resource-group hearthy-foundation-rg --sku B1 --is-linux

# Create Web App
az webapp create --resource-group hearthy-foundation-rg --plan hearthy-foundation-plan --name hearthy-foundation --runtime "NODE|18-lts"

# Configure environment variables
az webapp config appsettings set --resource-group hearthy-foundation-rg --name hearthy-foundation --settings VITE_SUPABASE_URL=https://yhylsgjttmlzinodixmb.supabase.co VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InloeWxzZ2p0dG1semlub2RpeG1iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA1NTI5NjUsImV4cCI6MjA4NjEyODk2NX0.8dax5htQg8pu09CJJxM41PjHH2BMyUJv36FH03tpSpE

# Deploy from local git
cd dist
az webapp up --name hearthy-foundation --resource-group hearthy-foundation-rg --html
```

### Option 4: Deploy via VS Code

1. Install the "Azure App Service" extension in VS Code
2. Sign in to Azure
3. Right-click the `dist` folder
4. Select "Deploy to Web App"
5. Follow the prompts

## Post-Deployment

1. **Verify deployment**
   - Visit your app URL: `https://your-app-name.azurewebsites.net`

2. **Configure custom domain** (optional)
   - Go to Web App → Custom domains
   - Add your custom domain

3. **Enable HTTPS** (recommended)
   - Go to Web App → TLS/SSL settings
   - Set "HTTPS Only" to On

## Troubleshooting

- **App not loading**: Check Application logs in Azure Portal
- **Environment variables not working**: Ensure they're set in Azure Configuration, not just .env file
- **Routing issues**: Verify web.config is in the dist folder

## Files Prepared for Deployment

- `web.config` - IIS configuration for routing
- `dist/` - Production build folder
- `.deployment` - Azure deployment configuration
- `deploy.sh` - Deployment script

## Important Notes

- The `dist` folder contains the production build
- Environment variables are already configured in the build
- The app will be available at `https://your-app-name.azurewebsites.net`
