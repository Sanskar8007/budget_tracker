# Quick Start Guide

Get your Keyword Search Agent up and running in 5 minutes!

## Prerequisites

- Flutter SDK 3.8.1 or higher ([Install Flutter](https://flutter.dev/docs/get-started/install))
- A web browser (Chrome recommended for development)

## Step 1: Install Dependencies

```bash
flutter pub get
```

## Step 2: Run the App

```bash
# Run in Chrome
flutter run -d chrome

# Or run on any available device
flutter run
```

The app will open in your browser automatically!

## Step 3: Test the App

1. **Enter a keyword** in the search box:
   ```
   flutter
   ```

2. **Click "Search"** and wait for results

3. **Click "Excel"** to download the results as an Excel file

## Step 4: Build for Production

```bash
# Use the build script
./build.sh

# Or manually
flutter build web --release
```

Output will be in `build/web/`

## Step 5: Deploy

### Option A: Quick Test (Local Server)

```bash
cd build/web
python3 -m http.server 8000
```

Open http://localhost:8000 in your browser

### Option B: Deploy to Netlify (Easiest)

1. Go to [netlify.com](https://netlify.com)
2. Drag and drop the `build/web` folder
3. Done! Your app is live

### Option C: Deploy to Firebase

```bash
npm install -g firebase-tools
firebase login
firebase init hosting
firebase deploy
```

## Testing on iOS

1. Deploy your app (use any option above)
2. Open Safari on your iPhone/iPad
3. Navigate to your deployed URL
4. Tap Share → "Add to Home Screen"
5. Use like a native app!

## Troubleshooting

**Flutter not found?**
```bash
# Add Flutter to PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

**Dependencies error?**
```bash
flutter clean
flutter pub get
```

**Build fails?**
```bash
flutter doctor
# Fix any issues shown
```

## Next Steps

- Read [README.md](README.md) for technical details
- Read [USAGE_GUIDE.md](USAGE_GUIDE.md) for user instructions
- Read [DEPLOYMENT.md](DEPLOYMENT.md) for deployment options
- Read [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) for project overview

## Need Help?

- Check Flutter installation: `flutter doctor`
- View Flutter logs: `flutter logs`
- Clear cache: `flutter clean`
- Update Flutter: `flutter upgrade`

---

**That's it!** You're ready to search keywords and generate Excel files! 🎉
