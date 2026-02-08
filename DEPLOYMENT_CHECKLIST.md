# Azure Deployment Checklist

Use this checklist to ensure successful deployment to Azure Web App.

## Pre-Deployment

- [ ] Azure account created and active
- [ ] GitHub account created
- [ ] Code is ready and tested locally

## Azure Setup

- [ ] Created Azure Web App
  - [ ] Selected Node 18 LTS runtime
  - [ ] Chose Windows or Linux OS
  - [ ] Selected appropriate pricing tier
- [ ] Downloaded publish profile from Azure Portal
- [ ] Saved Azure Web App name

## GitHub Setup

- [ ] Created GitHub repository
- [ ] Repository is public or private (your choice)
- [ ] Added the following GitHub Secrets:
  - [ ] `AZURE_WEBAPP_PUBLISH_PROFILE` (entire .PublishSettings file content)
  - [ ] `AZURE_WEBAPP_NAME` (your Azure Web App name)
  - [ ] `VITE_SUPABASE_URL` (https://yhylsgjttmlzinodixmb.supabase.co)
  - [ ] `VITE_SUPABASE_ANON_KEY` (your Supabase anon key)

## Push Code to GitHub

```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Hearthy Foundation platform"

# Add GitHub remote (replace with your repo URL)
git remote add origin https://github.com/YOUR_USERNAME/hearthy-foundation.git

# Push to GitHub
git branch -M main
git push -u origin main
```

- [ ] Code pushed to GitHub repository
- [ ] GitHub Actions workflow started automatically
- [ ] Workflow completed successfully (check Actions tab)

## Post-Deployment

- [ ] App is accessible at `https://your-app-name.azurewebsites.net`
- [ ] Home page loads correctly
- [ ] Volunteer registration works
- [ ] Login/authentication works
- [ ] Dashboard loads correctly
- [ ] Supabase connection is working
- [ ] No console errors in browser

## Optional Enhancements

- [ ] Configure custom domain
- [ ] Enable HTTPS redirect
- [ ] Set up Application Insights for monitoring
- [ ] Configure auto-scaling rules
- [ ] Set up deployment slots for staging

## Troubleshooting

If deployment fails:

1. **Check GitHub Actions logs**
   - Go to Actions tab in GitHub
   - Click on failed workflow
   - Review error messages

2. **Verify GitHub Secrets**
   - All 4 secrets are added
   - No extra spaces in secret values
   - Publish profile is complete XML content

3. **Check Azure Web App**
   - App Service is running
   - Correct runtime selected (Node 18)
   - Deployment logs in Azure Portal

4. **Review files**
   - `web.config` exists in project root
   - `.github/workflows/azure-deploy.yml` exists
   - `.env` file is NOT pushed to GitHub (should be in .gitignore)

## Support Resources

- [GITHUB_AZURE_DEPLOYMENT.md](GITHUB_AZURE_DEPLOYMENT.md) - Full deployment guide
- [Azure Portal](https://portal.azure.com) - Manage your Azure resources
- [GitHub Repository Settings](https://github.com/YOUR_USERNAME/hearthy-foundation/settings) - Configure secrets

## Quick Commands

```bash
# Check git status
git status

# View GitHub Actions logs
# Go to: https://github.com/YOUR_USERNAME/hearthy-foundation/actions

# View Azure Web App logs
# Go to: https://portal.azure.com → Your Web App → Log stream

# Rebuild and redeploy
git add .
git commit -m "Update app"
git push origin main
```

---

**Your App URL**: `https://your-app-name.azurewebsites.net`

**Remember**: Every push to the `main` branch will trigger an automatic deployment!
