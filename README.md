# Keyword Search Agent - Web Scraping & Excel Generator

A Flutter web application that searches keywords across the internet and generates Excel sheets with the results. Fully accessible on iOS devices through Safari.

## Features

- 🔍 **Multi-Keyword Search**: Search multiple keywords simultaneously (comma or newline separated)
- 🌐 **Web Scraping**: Automatically scrapes Google search results
- 📊 **Excel Generation**: Creates formatted Excel files with search results
- 📱 **iOS Compatible**: Works perfectly on iOS Safari with download functionality
- 💾 **Instant Download**: Download Excel files directly to your device
- 🎨 **Modern UI**: Clean, responsive Material Design interface

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── models/
│   └── search_result.dart         # Data model for search results
├── services/
│   ├── search_service.dart        # Web scraping service
│   └── excel_service.dart         # Excel file generation
└── screens/
    └── search_screen.dart         # Main search interface
```

## Dependencies

- `http`: ^1.1.0 - HTTP requests for web scraping
- `html`: ^0.15.4 - HTML parsing
- `excel`: ^4.0.3 - Excel file generation
- `url_launcher`: ^6.2.1 - Open URLs in browser
- `path_provider`: ^2.1.1 - File system access
- `intl`: ^0.19.0 - Date formatting

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- A web browser (Chrome, Safari, Firefox, etc.)

### Installation

1. **Clone or navigate to the project directory**

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app in debug mode**
   ```bash
   flutter run -d chrome
   ```
   Or for other browsers:
   ```bash
   flutter run -d web-server
   ```

### Building for Production

#### Build for Web (iOS Safari Compatible)

```bash
flutter build web --release
```

The built files will be in the `build/web` directory.

#### Deploy to Web Server

You can deploy the `build/web` directory to any static hosting service:

- **Firebase Hosting**
  ```bash
  firebase deploy
  ```

- **Netlify**
  - Drag and drop the `build/web` folder to Netlify

- **Vercel**
  ```bash
  vercel --prod
  ```

- **GitHub Pages**
  - Push the `build/web` contents to your gh-pages branch

- **Simple HTTP Server (for testing)**
  ```bash
  cd build/web
  python3 -m http.server 8000
  ```
  Then access at `http://localhost:8000`

## Usage

1. **Enter Keywords**
   - Type one or more keywords in the search box
   - Separate multiple keywords with commas or newlines
   - Example: `flutter, dart, mobile development`

2. **Search**
   - Click the "Search" button
   - The app will scrape Google search results for each keyword
   - Results will appear in the list below

3. **View Results**
   - Each result shows:
     - Keyword tag
     - Title
     - URL
     - Description
   - Click any result to open the URL in a new tab

4. **Download Excel**
   - Click the "Excel" button to generate and download an Excel file
   - The file includes all search results with columns:
     - Keyword
     - Title
     - URL
     - Description
     - Timestamp

## iOS Safari Usage

### Accessing the Web App on iOS

1. **Deploy the app** to a web hosting service (see deployment options above)

2. **Open Safari** on your iOS device

3. **Navigate** to your deployed URL

4. **Add to Home Screen** (optional):
   - Tap the Share button
   - Select "Add to Home Screen"
   - The app will work like a native app

### Downloading Excel Files on iOS

When you click the "Excel" button:
- Safari will automatically download the file
- Check your Downloads folder in the Files app
- You can open the file with Numbers, Excel, or any spreadsheet app

## Technical Details

### Web Scraping

The app uses HTTP requests to fetch Google search results and parses the HTML to extract:
- Page titles
- URLs
- Descriptions

**Note**: Web scraping may be rate-limited or blocked by Google. For production use, consider:
- Using Google Custom Search API
- Implementing proxy rotation
- Adding request delays
- Using alternative search engines

### Excel Generation

The Excel service creates properly formatted spreadsheets with:
- Styled headers (green background, white text)
- Auto-adjusted column widths
- Formatted timestamps
- Multiple rows for multiple results

### Cross-Platform Support

While optimized for web/iOS, the app also works on:
- Android (via web browser or native build)
- Desktop browsers (Chrome, Firefox, Safari, Edge)
- Desktop apps (Windows, macOS, Linux with native builds)

## Development

### Running Tests

```bash
flutter test
```

### Code Analysis

```bash
flutter analyze
```

### Format Code

```bash
flutter format lib/
```

## Troubleshooting

### No Search Results

- **Issue**: Google may block scraping attempts
- **Solution**: 
  - Try again after a few minutes
  - Use a VPN
  - Implement Google Custom Search API
  - Use alternative search engines

### Excel Download Not Working

- **iOS Safari**: Check Downloads in Files app
- **Desktop**: Check browser's download folder
- **Permissions**: Ensure browser allows downloads

### CORS Errors

- **Issue**: Cross-Origin Resource Sharing errors
- **Solution**: 
  - Deploy to a proper web server
  - Use a CORS proxy for development
  - Implement a backend API

## Future Enhancements

- [ ] Google Custom Search API integration
- [ ] Support for more search engines (Bing, DuckDuckGo)
- [ ] Advanced filtering options
- [ ] Search history
- [ ] Batch keyword import from file
- [ ] Custom Excel templates
- [ ] PDF export option
- [ ] Dark mode
- [ ] Multi-language support

## License

This project is open source and available under the MIT License.

## Support

For issues, questions, or contributions, please open an issue on the project repository.

---

**Built with Flutter** 💙 | **Optimized for iOS Safari** 📱
