# UHA - Unified Health Alliance

## Deploy to Netlify

Your Flutter web app is ready to deploy! 

### Option 1: Drag and Drop (Easiest)
1. Go to [Netlify Drop](https://app.netlify.com/drop)
2. Drag the `build/web` folder to the upload area
3. Your site will be live in seconds!

### Option 2: Netlify CLI
```bash
# Install Netlify CLI globally
npm install -g netlify-cli

# Deploy the build folder
netlify deploy --prod --dir=build/web
```

### Option 3: Connect Git Repository
1. Push your code to GitHub/GitLab/Bitbucket
2. Go to [Netlify](https://app.netlify.com/)
3. Click "Add new site" → "Import an existing project"
4. Connect your repository
5. Netlify will automatically use the `netlify.toml` configuration

### Build Output
The production build is located in: `build/web`

### Configuration
- `netlify.toml` is already configured
- Single Page Application routing is set up
- Flutter version: 3.10.3

Your app URL will be: `https://your-site-name.netlify.app`
