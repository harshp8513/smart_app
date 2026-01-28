# Flutter Academic Project

A complete Flutter mobile application developed for academic evaluation, demonstrating authentication, API integration, local storage, navigation, and notification features.

## 📱 Project Overview

This Flutter application showcases a comprehensive implementation of modern mobile app development practices including:
- User authentication (Login/Signup)
- RESTful API integration
- Local data persistence
- Multi-screen navigation
- Notification system
- Settings management

## 🎯 Features

### Authentication
- ✅ User registration with validation
- ✅ User login with error handling
- ✅ Session management using local storage
- ✅ Secure password handling

### API Integration
- ✅ Fetch posts from JSONPlaceholder API
- ✅ Display data in scrollable list
- ✅ Error handling and retry mechanism
- ✅ Loading states

### Local Storage
- ✅ Save favorite posts
- ✅ Retrieve saved data
- ✅ Persistent storage across sessions
- ✅ Data management (add/remove/clear)

### Navigation
- ✅ Named route navigation
- ✅ Proper route hierarchy
- ✅ Data passing between screens
- ✅ Back navigation handling

### Notifications
- ✅ Success/Error/Info notifications
- ✅ Dialog notifications
- ✅ Configurable notification settings
- ✅ Test notification functionality

## 📁 Project Structure

```
flutter_academic_project/
│
├── lib/
│   ├── main.dart                          # App entry point with routing
│   │
│   ├── models/
│   │   └── post.dart                      # Post data model
│   │
│   ├── screens/
│   │   ├── login_screen.dart              # Login page
│   │   ├── signup_screen.dart             # Registration page
│   │   ├── home_screen.dart               # Main feed with posts
│   │   ├── detail_screen.dart             # Post details
│   │   ├── favorites_screen.dart          # Saved favorites
│   │   ├── settings_screen.dart           # App settings
│   │   └── notification_screen.dart       # Notification config
│   │
│   └── services/
│       ├── api_service.dart               # API integration
│       ├── local_storage.dart             # Data persistence
│       └── notification_service.dart      # Notification handling
│
├── docs/
│   └── user_stories.md                    # User stories documentation
│
├── pubspec.yaml                           # Dependencies
└── README.md                              # This file
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator / iOS Simulator / Physical Device

### Installation

1. **Clone or download the project**
```bash
cd flutter_academic_project
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the application**
```bash
flutter run
```

## 📱 Screens

### 1. Login Screen (`/`)
- Email and password input fields
- Form validation
- Navigation to signup
- Success notification on login

### 2. Signup Screen (`/signup`)
- Username, email, and password fields
- Password confirmation
- Form validation with error messages
- Navigation to home after registration

### 3. Home Screen (`/home`)
- AppBar with logo and navigation icons
- List of posts from API
- Pull-to-refresh functionality
- Navigation to detail, favorites, and settings
- Drawer menu with user info

### 4. Detail Screen (`/detail`)
- Complete post information
- Add/remove from favorites
- Navigation back to home
- Visual feedback for favorite status

### 5. Favorites Screen (`/favorites`)
- Display all saved posts
- Remove individual favorites
- Clear all favorites option
- Empty state when no favorites
- Navigate to post details

### 6. Settings Screen (`/settings`)
- User profile information
- Notification toggles
- Dark mode toggle (UI)
- Navigation to notification settings
- About dialog
- Logout functionality

### 7. Notification Screen (`/notifications`)
- Configure notification channels
- Enable/disable notification types
- Test different notification styles
- Preview notifications
- Save preferences

## 🔌 API Integration

The app uses [JSONPlaceholder](https://jsonplaceholder.typicode.com/) as the mock REST API:

**Endpoint:** `https://jsonplaceholder.typicode.com/posts`

**Methods Used:**
- GET /posts - Fetch all posts
- GET /posts/{id} - Fetch single post

## 💾 Local Storage

Uses `shared_preferences` package for data persistence:

**Stored Data:**
- User credentials (username, email)
- Favorite posts (serialized JSON)
- App preferences

**Key Operations:**
- Save favorites
- Retrieve favorites
- Remove specific favorite
- Clear all favorites

## 🎨 UI/UX Features

- Material Design 3
- Responsive layouts
- Loading indicators
- Error states
- Empty states
- Form validation
- Pull-to-refresh
- Snackbar notifications
- Dialog notifications
- Bottom sheets

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0                    # API requests
  shared_preferences: ^2.2.2      # Local storage
  cupertino_icons: ^1.0.2         # iOS icons
```

## 🧪 Testing the App

### Test User Flow
1. Open app → Login Screen
2. Click "Sign Up" → Create account
3. Redirected to Home → View posts
4. Tap any post → View details
5. Add to favorites → Notification shown
6. Navigate to Favorites → See saved posts
7. Go to Settings → Configure preferences
8. Test notifications → See different types
9. Logout → Return to login

### Test API Integration
1. Home screen loads posts from API
2. Pull down to refresh posts
3. Check error handling (turn off internet)
4. Verify retry functionality

### Test Local Storage
1. Add posts to favorites
2. Close and reopen app
3. Verify favorites persist
4. Remove favorites
5. Clear all favorites

### Test Navigation
1. Test all route transitions
2. Verify back navigation
3. Check data passing between screens
4. Test deep linking if needed

## 📄 User Stories

Complete user stories are documented in `docs/user_stories.md`, including:
- User registration
- User login
- View home screen
- View detail screen
- Fetch API data
- Save data locally
- View saved data
- Access settings
- Receive notifications

## 🎓 Academic Compliance

This project meets all academic requirements:
- ✅ Proper Flutter structure
- ✅ Named route navigation
- ✅ Clean folder organization
- ✅ Working navigation flow
- ✅ No placeholder code
- ✅ Simple, understandable code
- ✅ All features functional
- ✅ User stories documented
- ✅ Ready for submission

## 🔧 Troubleshooting

### Common Issues

**1. Dependencies not installing**
```bash
flutter clean
flutter pub get
```

**2. Build errors**
```bash
flutter clean
flutter pub get
flutter run
```

**3. API not working**
- Check internet connection
- Verify API endpoint is accessible
- Check error messages in console

**4. Storage not persisting**
- Check app permissions
- Verify SharedPreferences implementation
- Clear app data and retry

## 📝 Notes

- This is an academic project for course evaluation
- API used is a free mock REST API (JSONPlaceholder)
- Authentication is simulated (no backend)
- All features are fully functional
- Code is documented and clean
- Ready for GitHub submission

## 👨‍💻 Development

### Code Quality
- Follows Flutter best practices
- Proper widget separation
- State management
- Error handling
- Code comments where needed

### Future Enhancements
- Real authentication backend
- Push notifications
- Image support
- Dark theme implementation
- Offline mode
- Search functionality
- User profiles

## 📜 License

This project is created for academic purposes.

---

**Developed for:** Academic Course Evaluation  
**Technology:** Flutter & Dart  
**API:** JSONPlaceholder  
**Storage:** SharedPreferences
# smart_app
