# Deployment Guide - Keyword Search Agent

This guide will help you deploy the Keyword Search Agent web app to various platforms, making it accessible on iOS Safari and other browsers.

## Prerequisites

Before deploying, ensure you have:
- Flutter SDK installed (3.8.1 or higher)
- Completed `flutter pub get` to install dependencies
- Tested the app locally with `flutter run -d chrome`

## Building for Web

### 1. Build the Web App

```bash
# Navigate to project directory
cd /path/to/keyword_search_agent

# Build for web (production)
flutter build web --release

# The output will be in: build/web/
```

### 2. Test the Build Locally

```bash
# Serve the built files locally
cd build/web
python3 -m http.server 8000

# Open in browser: http://localhost:8000
```

## Deployment Options

### Option 1: Firebase Hosting (Recommended for iOS)

Firebase Hosting provides fast, secure hosting with automatic SSL.

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in your project
firebase init hosting

# When prompted:
# - Select "Use an existing project" or create new
# - Set public directory to: build/web
# - Configure as single-page app: Yes
# - Set up automatic builds: No

# Deploy
firebase deploy --only hosting

# Your app will be live at: https://your-project.firebaseapp.com
```

### Option 2: Netlify

Netlify offers simple drag-and-drop deployment.

**Method A: Drag and Drop**
1. Go to [netlify.com](https://netlify.com)
2. Sign up or log in
3. Drag the `build/web` folder to the deployment area
4. Your site will be live in seconds!

**Method B: Netlify CLI**
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
cd build/web
netlify deploy --prod

# Follow the prompts to create/select a site
```

### Option 3: Vercel

Vercel provides excellent performance and easy deployment.

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
cd build/web
vercel --prod

# Follow the prompts
```

### Option 4: GitHub Pages

Host for free on GitHub Pages.

```bash
# Build the app
flutter build web --release --base-href "/your-repo-name/"

# Create gh-pages branch
git checkout -b gh-pages

# Copy build files
cp -r build/web/* .

# Commit and push
git add .
git commit -m "Deploy to GitHub Pages"
git push origin gh-pages

# Enable GitHub Pages in repository settings
# Your site: https://username.github.io/your-repo-name/
```

### Option 5: AWS S3 + CloudFront

For enterprise-grade hosting with AWS.

```bash
# Install AWS CLI
pip install awscli

# Configure AWS credentials
aws configure

# Create S3 bucket
aws s3 mb s3://your-bucket-name

# Enable static website hosting
aws s3 website s3://your-bucket-name --index-document index.html

# Upload files
aws s3 sync build/web/ s3://your-bucket-name --acl public-read

# (Optional) Set up CloudFront for CDN and HTTPS
```

### Option 6: Docker + Any Cloud Provider

Create a containerized deployment.

**Create Dockerfile:**
```dockerfile
FROM nginx:alpine

# Copy built Flutter web app
COPY build/web /usr/share/nginx/html

# Copy nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
```

**Create nginx.conf:**
```nginx
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    server {
        listen 80;
        server_name localhost;
        root /usr/share/nginx/html;
        index index.html;

        location / {
            try_files $uri $uri/ /index.html;
        }
    }
}
```

**Build and run:**
```bash
# Build Docker image
docker build -t keyword-search-agent .

# Run locally
docker run -p 8080:80 keyword-search-agent

# Deploy to cloud (example: Google Cloud Run)
gcloud run deploy keyword-search-agent --image keyword-search-agent --platform managed
```

## iOS Safari Configuration

### Making Your App iOS-Friendly

The app is already configured for iOS Safari with:
- ✅ Responsive viewport meta tags
- ✅ Apple mobile web app capable
- ✅ Apple touch icons
- ✅ Proper manifest.json
- ✅ Download functionality for Excel files

### Adding to iOS Home Screen

Users can add your web app to their iOS home screen:

1. Open Safari on iOS
2. Navigate to your deployed URL
3. Tap the Share button (square with arrow)
4. Scroll and tap "Add to Home Screen"
5. Name the app and tap "Add"
6. The app icon will appear on the home screen

### Testing on iOS

1. **Using Safari on Mac** (with iOS Simulator):
   ```bash
   # Open iOS Simulator
   open -a Simulator
   
   # Open Safari and navigate to your URL
   ```

2. **Using Real iOS Device**:
   - Deploy to any hosting service
   - Open Safari on your iPhone/iPad
   - Navigate to the deployed URL
   - Test all functionality

3. **Using BrowserStack** (for testing multiple iOS versions):
   - Sign up at [browserstack.com](https://browserstack.com)
   - Select iOS Safari
   - Enter your deployed URL

## Post-Deployment Checklist

- [ ] App loads correctly on desktop browsers
- [ ] App loads correctly on iOS Safari
- [ ] Search functionality works
- [ ] Excel download works on iOS
- [ ] Excel download works on desktop
- [ ] Responsive design works on mobile
- [ ] Add to Home Screen works on iOS
- [ ] HTTPS is enabled (required for iOS features)
- [ ] All links open correctly
- [ ] No console errors

## Custom Domain Setup

### Firebase Hosting
```bash
firebase hosting:channel:deploy production --only hosting
firebase hosting:channel:open production
```

### Netlify
1. Go to Site Settings → Domain Management
2. Add custom domain
3. Follow DNS configuration instructions

### Vercel
1. Go to Project Settings → Domains
2. Add your domain
3. Configure DNS records

## Environment Variables (Optional)

If you add API keys (e.g., Google Custom Search API):

1. Create `.env` file (don't commit to git)
2. Add to `.gitignore`
3. Use `flutter_dotenv` package
4. Set environment variables in hosting platform

## Monitoring and Analytics

### Add Google Analytics

Edit `web/index.html`:
```html
<head>
  <!-- ... existing tags ... -->
  
  <!-- Google Analytics -->
  <script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
  <script>
    window.dataLayer = window.dataLayer || [];
    function gtag(){dataLayer.push(arguments);}
    gtag('js', new Date());
    gtag('config', 'GA_MEASUREMENT_ID');
  </script>
</head>
```

## Troubleshooting

### CORS Issues
- Use a backend proxy for API calls
- Configure CORS headers on your server
- Use Firebase Functions or Netlify Functions

### Excel Download Not Working
- Ensure HTTPS is enabled
- Check browser console for errors
- Verify file permissions

### Slow Loading
- Enable compression on server
- Use CDN (CloudFront, Cloudflare)
- Optimize assets with `flutter build web --release`

### iOS Safari Specific Issues
- Clear Safari cache
- Check iOS version compatibility
- Test in private browsing mode

## Security Considerations

1. **Rate Limiting**: Implement rate limiting for search requests
2. **API Keys**: Never expose API keys in client-side code
3. **HTTPS**: Always use HTTPS in production
4. **CSP Headers**: Configure Content Security Policy
5. **Input Validation**: Sanitize user inputs

## Continuous Deployment

### GitHub Actions Example

Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Firebase Hosting

on:
  push:
    branches:
      - main

jobs:
  build_and_deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.8.1'
      
      - run: flutter pub get
      - run: flutter build web --release
      
      - uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
          channelId: live
          projectId: your-project-id
```

## Support

For deployment issues:
- Check hosting provider documentation
- Review Flutter web deployment guide: https://docs.flutter.dev/deployment/web
- Check browser console for errors
- Test in incognito/private mode

---

**Ready to Deploy?** Choose your hosting platform and follow the steps above! 🚀
