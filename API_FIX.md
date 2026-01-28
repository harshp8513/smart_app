# 🔧 QUICK FIX - API Not Loading Issue

## The Problem
You're seeing "Failed to load posts" on the Home screen. This is a **network permission** issue.

## ✅ Solution (Choose One Based on Your Platform)

### For iOS (What you're using based on your screenshot)

#### Option 1: Clean and Rebuild (Recommended)
```bash
# Step 1: Stop the app (press Ctrl+C in terminal)

# Step 2: Clean the project
flutter clean

# Step 3: Get dependencies
flutter pub get

# Step 4: Rebuild and run
flutter run
```

#### Option 2: Reset iOS Simulator
```bash
# Stop the app
# In Terminal:
xcrun simctl erase all

# Then run again:
flutter run
```

#### Option 3: Check Simulator Internet
1. Open **Safari** on the iOS simulator
2. Try to browse to: `https://www.google.com`
3. If Safari doesn't work:
   - **Restart the simulator** (Device → Restart)
   - Run the app again

### For Android

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

## 🔍 What Was Fixed

I've updated these files to fix the network issue:

1. **`lib/services/api_service.dart`**
   - Added better error handling
   - Added timeout (30 seconds)
   - Added detailed error messages
   - Added debug logging

2. **`ios/Runner/Info.plist`** (NEW FILE)
   - Added network permissions for iOS
   - Allows HTTP/HTTPS requests

3. **`android/app/src/main/AndroidManifest.xml`** (NEW FILE)
   - Added INTERNET permission
   - Added network state access

4. **`lib/screens/home_screen.dart`**
   - Better error display with troubleshooting tips

## 📱 After Running the Fix

You should see in the console:
```
Fetching posts from: https://jsonplaceholder.typicode.com/posts
Response status: 200
Successfully loaded 100 posts
```

## ⚠️ If Still Not Working

### Check 1: Test the API Directly
Open your browser and go to:
```
https://jsonplaceholder.typicode.com/posts
```
You should see JSON data. If you don't, your internet has issues.

### Check 2: Simulator Internet
1. Open Safari on simulator
2. Try browsing any website
3. If Safari doesn't work, restart simulator

### Check 3: Use Physical Device
```bash
# Connect iPhone/iPad via USB
# Then run:
flutter devices

# You should see your device listed
# Run on that device:
flutter run -d [device-id]
```

### Check 4: Check Console for Errors
Run with verbose logging:
```bash
flutter run --verbose
```

Look for error messages that start with "Error fetching posts:"

## 🎯 Expected Behavior After Fix

✅ Home screen loads posts automatically
✅ You see a list of 100 posts
✅ You can scroll through posts
✅ You can pull down to refresh
✅ You can tap any post to see details

## 🚨 Emergency Solution: Use Mock Data

If you **absolutely can't** get internet working right now and need to demo the app, you can use temporary mock data:

**Edit `lib/services/api_service.dart` temporarily:**

Find the `fetchPosts()` function and replace it with:
```dart
Future<List<Post>> fetchPosts() async {
  // TEMPORARY MOCK DATA - REMOVE AFTER FIXING NETWORK
  await Future.delayed(const Duration(seconds: 1));
  
  return List.generate(10, (index) => Post(
    id: index + 1,
    userId: 1,
    title: "Sample Post ${index + 1}",
    body: "This is a sample post body. Replace with real API once network is working.",
  ));
}
```

**⚠️ WARNING**: This is only for **emergency testing**. Remove it and use the real API!

## 📋 Checklist

Before running the app again:

- [ ] Stopped the running app
- [ ] Ran `flutter clean`
- [ ] Ran `flutter pub get`
- [ ] Checked simulator/device has internet (test in Safari/Chrome)
- [ ] Ran `flutter run`
- [ ] Checked console for "Successfully loaded X posts"

## 📞 Need More Help?

Read the detailed guide: `NETWORK_TROUBLESHOOTING.md`

---

**TL;DR**: Run these commands and it should work:
```bash
flutter clean
flutter pub get
flutter run
```

If your iOS simulator can't access the internet, restart the simulator!
