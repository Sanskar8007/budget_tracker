#!/bin/bash

# Keyword Search Agent - Build Script
# This script builds the Flutter web app for production

echo "🚀 Building Keyword Search Agent..."
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed or not in PATH"
    echo "Please install Flutter from: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✓ Flutter found: $(flutter --version | head -n 1)"
echo ""

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✓ Dependencies installed"
echo ""

# Run analysis
echo "🔍 Running code analysis..."
flutter analyze

if [ $? -ne 0 ]; then
    echo "⚠️  Code analysis found issues (continuing anyway)"
else
    echo "✓ Code analysis passed"
fi
echo ""

# Build for web
echo "🏗️  Building for web (release mode)..."
flutter build web --release

if [ $? -ne 0 ]; then
    echo "❌ Build failed"
    exit 1
fi

echo ""
echo "✅ Build completed successfully!"
echo ""
echo "📁 Output directory: build/web/"
echo ""
echo "To test locally, run:"
echo "  cd build/web && python3 -m http.server 8000"
echo ""
echo "To deploy, see DEPLOYMENT.md for instructions"
echo ""
