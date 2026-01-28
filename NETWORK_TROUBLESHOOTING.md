# Network & API Troubleshooting Guide

## Issue: "Failed to load posts. Please try again."

If you're seeing this error on the Home screen, follow these steps:

## Quick Fixes

### For iOS (iPhone/iPad Simulator or Device)

#### Solution 1: Allow Network Access
The app needs permission to access the internet. The `Info.plist` file has been configured with network permissions.

**Steps:**
1. Stop the app completely
2. Clean the build: `flutter clean`
3. Get dependencies: `flutter pub get`
4. Rebuild and run: `flutter run`

#### Solution 2: Check Simulator Internet
1. Open Safari on the iOS simulator
2. Try browsing any website
3. If Safari doesn't work, restart the simulator
4. Run the app again

#### Solution 3: Use Physical Device
If simulator internet isn't working:
1. Connect your iPhone/iPad
2. Run: `flutter devices` to see connected devices
3. Run: `flutter run -d <device-id>`

### For Android

#### Solution 1: Check Internet Permission
The `AndroidManifest.xml` has been configured with internet permissions.

**Steps:**
1. Stop the app
2. Clean: `flutter clean`
3. Rebuild: `flutter run`

#### Solution 2: Check Emulator Internet
1. Open Chrome on Android emulator
2. Try browsing any website
3. If not working, restart emulator
4. Settings → Network & Internet → Check Wi-Fi

### For Both Platforms

#### Solution 1: Test API Manually
Open your browser and visit:
```
https://jsonplaceholder.typicode.com/posts
```
You should see JSON data. If not, your internet connection has issues.

#### Solution 2: Check Console Logs
When the error appears, check the debug console for detailed error messages:
```
flutter run --verbose
```

Look for lines starting with:
- "Fetching posts from:"
- "Response status:"
- "Error fetching posts:"

#### Solution 3: Try Alternative API Service
If JSONPlaceholder is down, you can modify the API URL (though this is rare).

## Understanding the Error States

### Error Message: "No internet connection"
- **Cause**: Device/emulator has no network access
- **Fix**: Enable internet on device/emulator

### Error Message: "Connection timeout"
- **Cause**: API server is slow or unreachable
- **Fix**: Wait and retry, or check internet speed

### Error Message: "Server returned status code: XXX"
- **Cause**: API returned an error
- **Fix**: API might be temporarily down, retry later

## Files Modified to Fix Network Issues

1. **`lib/services/api_service.dart`**
   - Added timeout handling
   - Better error messages
   - Debug print statements

2. **`ios/Runner/Info.plist`**
   - Added NSAppTransportSecurity
   - Allows arbitrary loads (for development)
   - Network usage description

3. **`android/app/src/main/AndroidManifest.xml`**
   - Added INTERNET permission
   - Added ACCESS_NETWORK_STATE permission
   - Enabled cleartext traffic

## Testing the Fix

### Step 1: Clean Build
```bash
flutter clean
flutter pub get
```

### Step 2: Run with Logs
```bash
flutter run --verbose
```

### Step 3: Check Console Output
When the home screen loads, you should see:
```
Fetching posts from: https://jsonplaceholder.typicode.com/posts
Response status: 200
Successfully loaded 100 posts
```

### Step 4: If Still Not Working

**Test 1: Check Device Internet**
```bash
# On iOS Simulator
xcrun simctl spawn booted log stream --predicate 'processImagePath contains "Runner"'

# On Android Emulator
adb logcat | grep flutter
```

**Test 2: Use Physical Device**
- Physical devices usually have more reliable internet
- Connect via USB
- Enable USB debugging (Android) or trust device (iOS)
- Run: `flutter run`

**Test 3: Check Firewall**
- Some corporate networks block API calls
- Try on mobile data (physical device)
- Try on different Wi-Fi network

## Alternative: Use Mock Data (For Testing Only)

If you absolutely can't get internet working, you can temporarily use mock data:

**Edit `lib/services/api_service.dart`:**
```dart
Future<List<Post>> fetchPosts() async {
  // Temporary mock data for testing
  await Future.delayed(Duration(seconds: 1)); // Simulate network delay
  
  return [
    Post(id: 1, userId: 1, title: "Test Post 1", body: "This is a test post"),
    Post(id: 2, userId: 1, title: "Test Post 2", body: "This is another test"),
    Post(id: 3, userId: 1, title: "Test Post 3", body: "Third test post"),
  ];
}
```

**Note:** Remove this mock data once network is working!

## Common Developer Mistakes

❌ **Mistake 1**: Forgetting to add internet permission
✅ **Solution**: Check AndroidManifest.xml and Info.plist

❌ **Mistake 2**: Simulator has no internet
✅ **Solution**: Restart simulator, check network settings

❌ **Mistake 3**: Firewall blocking requests
✅ **Solution**: Try physical device or different network

❌ **Mistake 4**: API endpoint typo
✅ **Solution**: Double-check URL in api_service.dart

## Verify Everything is Working

✅ Console shows "Fetching posts from: ..."
✅ Console shows "Response status: 200"
✅ Console shows "Successfully loaded X posts"
✅ Home screen shows list of posts
✅ No error icon on screen
✅ Pull-to-refresh works

## Still Having Issues?

1. **Check API Status**: Visit https://jsonplaceholder.typicode.com in browser
2. **Try curl**: `curl https://jsonplaceholder.typicode.com/posts`
3. **Check Flutter doctor**: `flutter doctor -v`
4. **Update Flutter**: `flutter upgrade`
5. **Clear everything**:
   ```bash
   flutter clean
   rm -rf ios/Pods ios/Podfile.lock
   flutter pub get
   cd ios && pod install && cd ..
   flutter run
   ```

## Contact Support

If none of these solutions work:
1. Share console error messages
2. Share Flutter doctor output: `flutter doctor -v`
3. Share network test results
4. Specify device type (simulator/physical, iOS/Android)

---

**Remember**: The API is working fine (JSONPlaceholder is very reliable). The issue is almost always:
1. Device/simulator internet connection
2. Missing permissions in config files
3. Network firewall blocking requests

Follow the steps above and you'll get it working! 🚀
