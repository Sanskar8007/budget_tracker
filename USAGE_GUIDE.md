# Usage Guide - Keyword Search Agent

Complete guide on how to use the Keyword Search Agent web application.

## Table of Contents
1. [Getting Started](#getting-started)
2. [Searching Keywords](#searching-keywords)
3. [Viewing Results](#viewing-results)
4. [Downloading Excel Files](#downloading-excel-files)
5. [iOS Safari Guide](#ios-safari-guide)
6. [Tips & Best Practices](#tips--best-practices)
7. [Troubleshooting](#troubleshooting)

## Getting Started

### Accessing the App

**On Desktop:**
1. Open your web browser (Chrome, Firefox, Safari, Edge)
2. Navigate to the deployed URL
3. The app will load instantly

**On iOS:**
1. Open Safari on your iPhone or iPad
2. Navigate to the deployed URL
3. For best experience, add to Home Screen (see iOS Safari Guide)

### First Look

When you open the app, you'll see:
- **Search Box**: Blue header area with text input
- **Search Button**: White button to start searching
- **Excel Button**: Green button to download results
- **Results Area**: Empty initially, will show search results

## Searching Keywords

### Single Keyword Search

1. **Enter a keyword** in the search box
   ```
   Example: flutter
   ```

2. **Click "Search"** button

3. **Wait** for results (usually 2-5 seconds)

4. **View results** in the list below

### Multiple Keywords Search

You can search multiple keywords at once using two methods:

**Method 1: Comma-Separated**
```
flutter, dart, mobile development
```

**Method 2: Line-Separated**
```
flutter
dart
mobile development
```

**Example:**
```
Input:
  artificial intelligence
  machine learning
  deep learning
  neural networks

Result: Will search all 4 keywords and show combined results
```

### Search Process

When you click Search:
1. ⏳ Button shows "Searching..."
2. 🔍 App scrapes Google for each keyword
3. 📊 Results appear in real-time
4. ✅ Status message shows total results found

## Viewing Results

### Result Card Layout

Each result card displays:

```
┌─────────────────────────────────────┐
│ [Keyword Tag]              🔗       │
│                                     │
│ Title of the Search Result          │
│ https://example.com/page            │
│                                     │
│ Description text from the search    │
│ result showing a preview of the     │
│ page content...                     │
└─────────────────────────────────────┘
```

**Components:**
- **Keyword Tag** (blue): Shows which keyword found this result
- **Title** (blue, bold): Clickable page title
- **URL** (green): Web address of the result
- **Description** (gray): Preview text from the page
- **Open Icon** (🔗): Click anywhere to open the link

### Interacting with Results

**Opening Links:**
- Click anywhere on a result card
- Link opens in a new browser tab
- Original app stays open

**Scrolling:**
- Scroll down to see more results
- Results are ordered by keyword, then relevance

**Status Message:**
- Shows at the top: "Found X results for Y keyword(s)"
- Updates after each search

## Downloading Excel Files

### Creating Excel File

1. **Perform a search** (must have results)

2. **Click "Excel" button** (green button in header)

3. **Wait** for generation (1-2 seconds)

4. **File downloads automatically**

### Excel File Contents

The generated Excel file includes:

**Columns:**
- **Keyword**: The search term used
- **Title**: Page title
- **URL**: Full web address
- **Description**: Page description
- **Timestamp**: When the search was performed

**Formatting:**
- Green header row with white text
- Auto-adjusted column widths
- Professional styling
- Easy to read and filter

**Example:**
```
| Keyword  | Title           | URL                    | Description      | Timestamp           |
|----------|-----------------|------------------------|------------------|---------------------|
| flutter  | Flutter - Docs  | https://flutter.dev    | Build beautiful  | 2025-10-30 14:30:00 |
| flutter  | Flutter GitHub  | https://github.com/... | Flutter repo     | 2025-10-30 14:30:01 |
```

### File Naming

Files are automatically named:
```
search_results_YYYYMMDD_HHMMSS.xlsx

Example: search_results_20251030_143000.xlsx
```

## iOS Safari Guide

### Adding to Home Screen

Make the app feel like a native iOS app:

1. **Open Safari** on your iPhone/iPad

2. **Navigate** to the app URL

3. **Tap Share button** (square with arrow pointing up)
   - Located at the bottom (iPhone) or top (iPad)

4. **Scroll down** and tap "Add to Home Screen"

5. **Edit name** if desired (default: "Keyword Search Agent")

6. **Tap "Add"** in the top right

7. **Find the icon** on your home screen

### Using the App on iOS

**Touch Interactions:**
- Tap search box to enter keywords
- Tap "Search" to start searching
- Tap "Excel" to download results
- Tap any result card to open the link

**Keyboard:**
- iOS keyboard appears automatically
- Use "Return" key for new lines
- Tap outside to dismiss keyboard

**Downloading Excel Files:**
1. Tap "Excel" button
2. File downloads automatically
3. Tap the download icon in Safari (arrow pointing down)
4. Tap the downloaded file
5. Choose "Open in..." to select an app:
   - Numbers (Apple's spreadsheet app)
   - Microsoft Excel
   - Google Sheets
   - Any other spreadsheet app

**Finding Downloaded Files:**
1. Open the **Files** app on iOS
2. Go to **Downloads** folder
3. Find your Excel file
4. Tap to open or share

### iOS Safari Features

**Full Screen Mode:**
- When added to Home Screen, app runs in full screen
- No Safari UI elements
- Feels like a native app

**Offline Behavior:**
- App requires internet connection to search
- Previously downloaded Excel files work offline

**Notifications:**
- Download notifications appear at the top
- Tap to view downloaded file

## Tips & Best Practices

### Effective Searching

**Be Specific:**
```
❌ Bad:  "app"
✅ Good: "flutter mobile app development"
```

**Use Multiple Keywords:**
```
✅ Search multiple related terms at once:
   "react native, flutter, ionic, xamarin"
```

**Avoid Special Characters:**
```
❌ Avoid: "what is @flutter?"
✅ Better: "what is flutter"
```

### Managing Results

**Review Before Downloading:**
- Check results are relevant
- Remove unwanted keywords and re-search if needed

**Organize Excel Files:**
- Download separate files for different topics
- Rename files with descriptive names
- Store in organized folders

**Batch Searching:**
- Search up to 10 keywords at once for efficiency
- More keywords = longer search time

### Performance Tips

**Search Speed:**
- Single keyword: ~2 seconds
- Multiple keywords: ~2 seconds per keyword
- Total time = (number of keywords × 2) seconds

**Rate Limiting:**
- Wait 30 seconds between large searches
- Avoid searching the same keywords repeatedly
- Google may temporarily block excessive requests

**Best Results:**
- Use during off-peak hours
- Clear browser cache if issues occur
- Try different keyword variations

## Troubleshooting

### No Results Found

**Problem:** Search returns no results or error message

**Solutions:**
1. Check internet connection
2. Try different keywords
3. Wait 1 minute and try again (rate limiting)
4. Use more specific search terms
5. Try searching one keyword at a time

### Excel Download Not Working

**On iOS:**
1. Check Safari settings → Downloads
2. Ensure "Downloads" folder exists in Files app
3. Try downloading again
4. Check storage space

**On Desktop:**
1. Check browser's download settings
2. Allow downloads from the site
3. Check download folder permissions
4. Try a different browser

### App Not Loading

**Solutions:**
1. Refresh the page (pull down on iOS)
2. Clear browser cache
3. Check internet connection
4. Try incognito/private mode
5. Update browser to latest version

### Search Taking Too Long

**Causes:**
- Too many keywords (>10)
- Slow internet connection
- Google rate limiting

**Solutions:**
1. Reduce number of keywords
2. Check internet speed
3. Wait and try again later
4. Search keywords individually

### Results Not Clickable

**Solutions:**
1. Ensure JavaScript is enabled
2. Update browser
3. Try different browser
4. Check for browser extensions blocking clicks

### Excel File Won't Open

**Solutions:**
1. Install a spreadsheet app (Excel, Numbers, Google Sheets)
2. Check file isn't corrupted (re-download)
3. Try opening in different app
4. Ensure file extension is .xlsx

## Advanced Usage

### Keyword Strategies

**Research Topics:**
```
Topic: "Machine Learning"
Keywords:
  - machine learning basics
  - supervised learning
  - unsupervised learning
  - neural networks
  - deep learning
```

**Competitive Analysis:**
```
Topic: "Competitor Research"
Keywords:
  - competitor name 1
  - competitor name 2
  - competitor name 3
  - industry trends
```

**Content Ideas:**
```
Topic: "Blog Post Ideas"
Keywords:
  - how to [topic]
  - best [topic] tools
  - [topic] tutorial
  - [topic] tips
```

### Excel File Usage

**After Downloading:**
1. Open in spreadsheet app
2. Sort by keyword or timestamp
3. Filter results
4. Add notes column
5. Share with team
6. Import into other tools

**Data Analysis:**
- Count results per keyword
- Identify common domains
- Track search trends over time
- Compare keyword effectiveness

## Keyboard Shortcuts

**Desktop:**
- `Ctrl/Cmd + A`: Select all text in search box
- `Ctrl/Cmd + V`: Paste keywords
- `Enter`: Submit search (when in search box)
- `Ctrl/Cmd + F`: Find in results (browser feature)

**iOS:**
- Long press: Select/Copy/Paste
- Swipe down: Dismiss keyboard
- Pull down: Refresh page

## Privacy & Data

**What's Stored:**
- Nothing! All searches are temporary
- No data saved on servers
- No tracking or analytics (unless added)

**What's Sent:**
- Search queries to Google
- No personal information
- No login required

**Excel Files:**
- Stored only on your device
- You control the files
- Can be deleted anytime

## Getting Help

**Common Questions:**
- See [README.md](README.md) for technical details
- See [DEPLOYMENT.md](DEPLOYMENT.md) for hosting info
- Check browser console for error messages

**Reporting Issues:**
- Note the exact error message
- Include browser and OS version
- Describe steps to reproduce
- Check if issue occurs in different browser

---

**Happy Searching!** 🔍📊

For more information, see:
- [README.md](README.md) - Technical documentation
- [DEPLOYMENT.md](DEPLOYMENT.md) - Deployment guide
