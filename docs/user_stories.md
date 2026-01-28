# User Stories

This document outlines the user stories implemented in the Flutter Academic Project.

## 1. User Registration
**As a** new user  
**I want to** register an account  
**So that** I can access the application

**Acceptance Criteria:**
- User can enter username, email, and password
- Password must be at least 6 characters
- Email must be valid format
- User receives confirmation upon successful registration
- User is redirected to home screen after registration

**Implementation:** `lib/screens/signup_screen.dart`

---

## 2. User Login
**As a** registered user  
**I want to** log in to my account  
**So that** I can access my personalized content

**Acceptance Criteria:**
- User can enter email and password
- Form validates input fields
- User receives error message for invalid credentials
- User is redirected to home screen upon successful login
- User data is saved locally for session management

**Implementation:** `lib/screens/login_screen.dart`

---

## 3. View Home Screen
**As a** logged-in user  
**I want to** view the home screen  
**So that** I can see a list of available posts

**Acceptance Criteria:**
- Home screen displays app logo and title
- Posts are fetched from external API
- Posts are displayed in a scrollable list
- Each post shows title and preview of content
- User can navigate to settings from home screen
- User can navigate to favorites from home screen

**Implementation:** `lib/screens/home_screen.dart`

---

## 4. View Detail Screen
**As a** user  
**I want to** view detailed information about a post  
**So that** I can read the complete content

**Acceptance Criteria:**
- User can tap on any post from home screen
- Detail screen shows complete post information
- User can see post ID, user ID, title, and full body
- User can add/remove post to/from favorites
- User can navigate back to home screen

**Implementation:** `lib/screens/detail_screen.dart`

---

## 5. Fetch Data from External API
**As a** user  
**I want to** view posts from an external source  
**So that** I can access current and relevant content

**Acceptance Criteria:**
- App fetches data from JSONPlaceholder API
- API endpoint: https://jsonplaceholder.typicode.com/posts
- Data is parsed and displayed in the UI
- Loading indicator shown while fetching data
- Error handling for failed API requests
- User can retry if data fetch fails

**Implementation:** `lib/services/api_service.dart`

---

## 6. Save Data Using Local Storage
**As a** user  
**I want to** save my favorite posts  
**So that** I can quickly access them later

**Acceptance Criteria:**
- User can mark posts as favorites
- Favorite posts are saved using shared_preferences
- Saved data persists across app sessions
- User receives confirmation when saving
- User can remove posts from favorites

**Implementation:** `lib/services/local_storage.dart`

---

## 7. View Saved Data
**As a** user  
**I want to** view all my saved favorite posts  
**So that** I can access my preferred content easily

**Acceptance Criteria:**
- Favorites screen displays all saved posts
- User can see which posts are marked as favorites
- User can tap on favorite post to view details
- User can remove posts from favorites list
- Empty state shown when no favorites exist
- User can clear all favorites at once

**Implementation:** `lib/screens/favorites_screen.dart`

---

## 8. Access Settings Menu
**As a** user  
**I want to** access the settings menu  
**So that** I can configure app preferences

**Acceptance Criteria:**
- Settings accessible from home screen
- User can view account information
- User can toggle notification preferences
- User can toggle dark mode (UI only)
- User can navigate to notification settings
- User can access about information
- User can logout from the app

**Implementation:** `lib/screens/settings_screen.dart`

---

## 9. Receive Notifications
**As a** user  
**I want to** receive notifications  
**So that** I stay informed about app activities

**Acceptance Criteria:**
- User receives success notification on login
- User receives notification when adding to favorites
- User receives notification when removing from favorites
- User can configure notification preferences
- User can test different notification types
- Notifications appear as snackbars or dialogs
- User can dismiss notifications

**Implementation:** `lib/services/notification_service.dart` and `lib/screens/notification_screen.dart`

---

## Technical Implementation Summary

### Navigation Flow
1. Login Screen → Home Screen
2. Signup Screen → Home Screen
3. Home Screen → Detail Screen
4. Home Screen → Favorites Screen
5. Home Screen → Settings Screen
6. Settings Screen → Notification Screen

### Data Flow
1. API Service fetches posts from JSONPlaceholder
2. Posts displayed on Home Screen
3. User selects post → Detail Screen
4. User favorites post → Local Storage saves data
5. Favorites Screen retrieves saved data from Local Storage

### Key Features
- ✅ Authentication (Login/Signup)
- ✅ API Integration (JSONPlaceholder)
- ✅ Local Storage (SharedPreferences)
- ✅ Named Route Navigation
- ✅ Notification System
- ✅ Settings Configuration
- ✅ Favorites Management
- ✅ Error Handling
- ✅ Form Validation
- ✅ Responsive UI
