# Setup and Installation Guide

This guide will help you set up and run the Flutter Academic Project on your local machine.

## Prerequisites

Before you begin, ensure you have the following installed:

### 1. Flutter SDK
- Download from: https://flutter.dev/docs/get-started/install
- Minimum version: 3.0.0
- Recommended: Latest stable version

### 2. Development Environment
Choose one:
- **Android Studio** (Recommended for beginners)
- **Visual Studio Code** with Flutter extensions
- **IntelliJ IDEA**

### 3. Platform-Specific Requirements

#### For Android Development:
- Android Studio
- Android SDK
- Android Emulator or Physical Device

#### For iOS Development (macOS only):
- Xcode
- iOS Simulator or Physical Device
- CocoaPods

## Step-by-Step Installation

### Step 1: Verify Flutter Installation

Open terminal/command prompt and run:
```bash
flutter doctor
```

This will check your environment and display a report. Address any issues shown.

### Step 2: Get the Project

Option A: Clone from Git
```bash
git clone <repository-url>
cd flutter_academic_project
```

Option B: Extract ZIP
```bash
unzip flutter_academic_project.zip
cd flutter_academic_project
```

### Step 3: Install Dependencies

Navigate to project directory and run:
```bash
flutter pub get
```

This will download all required packages listed in `pubspec.yaml`.

### Step 4: Verify Project Setup

Check for any issues:
```bash
flutter doctor
flutter pub get
```

### Step 5: Run the Application

#### Using Command Line:

**Option 1: Run on Connected Device**
```bash
flutter run
```

**Option 2: Run on Specific Device**
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

**Option 3: Run in Release Mode**
```bash
flutter run --release
```

#### Using IDE:

**Android Studio / IntelliJ:**
1. Open project
2. Wait for indexing to complete
3. Select device from dropdown
4. Click Run button (green play icon)

**VS Code:**
1. Open project
2. Press F5 or select Run > Start Debugging
3. Choose device from command palette

## Project Structure Verification

Ensure your project has this structure:
```
flutter_academic_project/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── post.dart
│   ├── screens/
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   ├── home_screen.dart
│   │   ├── detail_screen.dart
│   │   ├── favorites_screen.dart
│   │   ├── settings_screen.dart
│   │   └── notification_screen.dart
│   └── services/
│       ├── api_service.dart
│       ├── local_storage.dart
│       └── notification_service.dart
├── docs/
│   └── user_stories.md
├── pubspec.yaml
└── README.md
```

## Testing the Installation

### 1. Basic Functionality Test
1. App should launch to Login screen
2. Click "Sign Up" - should navigate to Signup screen
3. Fill form and submit - should show success notification
4. Should redirect to Home screen with posts

### 2. API Test
1. Home screen should display posts
2. Posts should load from JSONPlaceholder API
3. Pull down to refresh should work

### 3. Navigation Test
1. Click any post - should open Detail screen
2. Use back button - should return to Home
3. Click Settings icon - should open Settings
4. All navigation should work smoothly

### 4. Storage Test
1. Add post to favorites
2. Go to Favorites screen
3. Favorites should be visible
4. Close and reopen app
5. Favorites should persist

## Common Issues and Solutions

### Issue 1: "flutter: command not found"
**Solution:**
- Add Flutter to your PATH
- Restart terminal
- Run: `export PATH="$PATH:[PATH_TO_FLUTTER_SDK]/bin"`

### Issue 2: Dependencies not installing
**Solution:**
```bash
flutter clean
rm -rf .dart_tool/
flutter pub get
```

### Issue 3: Build fails
**Solution:**
```bash
flutter clean
flutter pub get
flutter doctor
# Address any issues shown
flutter run
```

### Issue 4: Android license issues
**Solution:**
```bash
flutter doctor --android-licenses
# Accept all licenses
```

### Issue 5: "Waiting for another flutter command to release the startup lock"
**Solution:**
```bash
# Delete the lock file
rm [FLUTTER_DIRECTORY]/bin/cache/lockfile
```

### Issue 6: Hot reload not working
**Solution:**
- Save the file again
- Press 'R' in terminal for full reload
- Stop and restart the app

### Issue 7: API not loading
**Solution:**
- Check internet connection
- Verify API endpoint: https://jsonplaceholder.typicode.com/posts
- Check device/emulator internet settings

### Issue 8: SharedPreferences not working
**Solution:**
- Check platform permissions
- Clear app data
- Reinstall the app

## Development Tips

### Hot Reload
- Save file: Automatic hot reload
- Press 'r' in terminal: Manual hot reload
- Press 'R' in terminal: Hot restart

### Debugging
- Use breakpoints in IDE
- Check console for error messages
- Use `print()` statements
- Use Flutter DevTools

### Performance
- Run in release mode for testing performance
- Use `--profile` mode for profiling
- Check for unnecessary rebuilds

## IDE Setup

### VS Code Extensions (Recommended)
1. Flutter
2. Dart
3. Flutter Widget Snippets
4. Awesome Flutter Snippets

### Android Studio Plugins
1. Flutter
2. Dart
3. Flutter Enhancement Suite

## Building for Production

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS (macOS only)
```bash
flutter build ios --release
```

## Environment Variables

No environment variables needed for this project. All configurations are in the code.

## API Configuration

The app uses JSONPlaceholder API:
- **Base URL:** https://jsonplaceholder.typicode.com
- **No API Key Required**
- **No Authentication Required**

To change API endpoint:
1. Open `lib/services/api_service.dart`
2. Modify `baseUrl` constant
3. Update API methods if needed

## Database Configuration

Uses SharedPreferences (local storage):
- No external database needed
- Data stored on device
- Automatic initialization
- No configuration required

## Running Tests

Currently, the project focuses on functional features. To add tests:

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/widget_test.dart
```

## Deployment Checklist

Before submitting or deploying:
- [ ] All dependencies installed
- [ ] App runs without errors
- [ ] All screens accessible
- [ ] API integration working
- [ ] Local storage functioning
- [ ] Navigation working
- [ ] Notifications displaying
- [ ] No console errors
- [ ] Code properly formatted
- [ ] Comments added where needed

## Support and Resources

### Official Documentation
- Flutter Docs: https://flutter.dev/docs
- Dart Docs: https://dart.dev/guides
- Pub.dev: https://pub.dev

### Community Support
- Stack Overflow: flutter tag
- Flutter Discord
- Reddit: r/FlutterDev

### Project-Specific Help
- Check README.md for project overview
- Review user_stories.md for features
- Examine code comments for implementation details

## Next Steps

After successful installation:
1. Review the code structure
2. Understand the navigation flow
3. Test all features
4. Customize as needed
5. Add additional features if required

## License

This project is for academic purposes.

---

**Last Updated:** January 2026  
**Flutter Version:** 3.0.0+  
**Dart Version:** 3.0.0+
