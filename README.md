# FoodAR - QR-based WebAR Food Preview System

A completely FREE, end-to-end QR-based WebAR food preview system built with Flutter and WebAR. The system allows users to scan QR codes to view 3D food models in augmented reality without any paid services.

## 🚀 Features

### Flutter Application
- **Splash Screen** - Beautiful app intro with auto-navigation
- **Local Authentication** - Complete auth flow (login, signup, forgot password)
- **QR Scanner** - Mobile camera integration for QR code scanning
- **Demo Menu** - Browse food items with AR viewing options
- **WebAR Integration** - WebView for seamless 3D model viewing
- **Responsive Design** - Mobile-first UI with modern Material Design

### WebAR Experience
- **3D Model Viewer** - Interactive 3D food models with Google's model-viewer
- **AR Mode Support** - Works on Android (Scene Viewer) and iOS (Quick Look)
- **Nutrition Information** - Detailed nutritional data and ingredients
- **Mobile Optimized** - Responsive design for all screen sizes
- **Offline Ready** - Static hosting compatible

## 📋 Tech Stack

### Flutter
- **Flutter SDK** - Cross-platform mobile development
- **qr_code_scanner** - QR code scanning functionality
- **webview_flutter** - WebView for WebAR content
- **shared_preferences** - Local data storage
- **Material Design 3** - Modern UI components

### WebAR
- **HTML5** - Semantic markup
- **CSS3** - Modern styling with animations
- **JavaScript** - Interactive functionality
- **Google model-viewer** - 3D model rendering
- **ARCore/ARKit** - Native AR support

## 🏗️ Project Structure

```
flutter_application_1/
├── lib/
│   ├── models/
│   │   └── user.dart                 # User data model
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart     # Login interface
│   │   │   ├── signup_screen.dart    # Registration interface
│   │   │   └── forgot_password_screen.dart  # Password reset
│   │   ├── splash_screen.dart        # App splash screen
│   │   ├── home_screen.dart          # Main dashboard
│   │   ├── qr_scanner_screen.dart    # QR code scanner
│   │   ├── demo_menu_screen.dart     # Demo food menu
│   │   └── webar_screen.dart        # WebView for WebAR
│   ├── services/
│   │   └── auth_service.dart         # Local authentication
│   ├── utils/                        # Utility functions
│   └── main.dart                     # App entry point
├── assets/
│   └── images/                       # App images and icons
├── webar/
│   ├── burger.html                   # Burger 3D model page
│   ├── pizza.html                    # Pizza 3D model page
│   └── (add more food items as needed)
├── pubspec.yaml                      # Flutter dependencies
└── README.md                         # This file
```

## 🛠️ Setup Instructions

### Prerequisites
- Flutter SDK (>= 3.10.7)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android/iOS device or emulator for testing

### Flutter App Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_application_1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### WebAR Setup

1. **Host the WebAR files**
   - Upload the `webar/` folder to GitHub Pages or any static hosting
   - Ensure HTTPS is enabled (required for AR functionality)

2. **Update URLs in Flutter app**
   - Edit `lib/screens/demo_menu_screen.dart`
   - Replace placeholder URLs with your actual WebAR URLs

3. **Test WebAR functionality**
   - Open the HTML files in a mobile browser
   - Verify 3D models load and AR mode works

## 📱 Usage Guide

### Authentication Flow
1. **Sign Up** - Create a new account with email and password
2. **Login** - Sign in with existing credentials
3. **Forgot Password** - Mock password reset (shows confirmation message)

### Main Features
1. **Scan QR Code** - Open camera to scan food QR codes
2. **View Menu** - Browse demo food menu with AR options
3. **View in AR** - Experience 3D food models in augmented reality

### QR Code Integration
- QR codes should contain URLs pointing to WebAR pages
- Example: `https://your-domain.com/webar/burger.html`
- The app automatically validates URLs and opens WebAR view

## 🔧 Configuration

### Camera Permissions
Add these permissions to your Android manifest:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" />
```

### iOS Configuration
Add to `Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to scan QR codes for AR food viewing</string>
```

## 🌐 WebAR Features

### Supported AR Platforms
- **Android**: Google Scene Viewer
- **iOS**: Apple Quick Look
- **WebXR**: Compatible browsers (Chrome, Safari)

### 3D Model Features
- **Auto-rotation** - Models rotate automatically
- **Camera controls** - Zoom, pan, rotate manually
- **AR placement** - Place models in real environment
- **Lighting** - Realistic shadows and reflections

## 📊 What Must Be Done Manually Later (Post-Implementation)

### 1. Firebase Auth Integration
**Location**: `lib/services/auth_service.dart`
- Replace local storage with Firebase Authentication
- Add Google Sign-In, Apple Sign-In options
- Implement email verification
- Add social auth providers

**Code to replace**:
```dart
// Current local storage
final prefs = await SharedPreferences.getInstance();

// Replace with:
import 'package:firebase_auth/firebase_auth.dart';
final FirebaseAuth _auth = FirebaseAuth.instance;
```

### 2. Backend Integration
**Location**: `lib/services/`
- Create API service for real backend communication
- Add REST API endpoints for user management
- Implement real-time data synchronization
- Add offline support with Firebase Firestore

**New files to create**:
- `lib/services/api_service.dart`
- `lib/services/database_service.dart`

### 3. Real User Management
**Location**: `lib/models/user.dart`
- Add user profile fields (avatar, preferences, dietary restrictions)
- Implement user roles (customer, admin, restaurant staff)
- Add user activity tracking
- Implement user settings

### 4. Analytics Integration
**Location**: `lib/main.dart` and screens
- Add Firebase Analytics for user behavior tracking
- Implement crash reporting with Firebase Crashlytics
- Add performance monitoring
- Track AR engagement metrics

**Code to add**:
```dart
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
```

### 5. 3D Model Optimization
**Location**: `webar/` folder
- Replace placeholder models with actual food 3D models (.glb/.usdz)
- Optimize models for mobile performance (< 10MB per model)
- Add texture compression and LOD (Level of Detail)
- Implement model loading states and error handling

**Model requirements**:
- GLB format for Android/Web
- USDZ format for iOS
- Compressed textures
- Proper UV mapping

### 6. Production Hosting
**WebAR Hosting**:
- Deploy to GitHub Pages, Netlify, or Vercel
- Set up custom domain with SSL certificate
- Implement CDN for faster model loading
- Add caching headers for static assets

**Backend Hosting**:
- Set up Firebase Functions or serverless backend
- Configure database with proper indexing
- Implement API rate limiting
- Add monitoring and logging

### 7. Advanced AR Features
**Location**: `webar/*.html`
- Add marker-based AR tracking
- Implement plane detection
- Add occlusion handling
- Create AR animations and interactions

### 8. Production Readiness Checklist

#### Security
- [ ] Add input validation and sanitization
- [ ] Implement rate limiting for API calls
- [ ] Add CSRF protection
- [ ] Secure QR code URL validation
- [ ] Add content security policy headers

#### Performance
- [ ] Implement lazy loading for 3D models
- [ ] Add image optimization and compression
- [ ] Implement caching strategies
- [ ] Add performance monitoring
- [ ] Optimize app bundle size

#### Testing
- [ ] Add unit tests for business logic
- [ ] Implement widget tests for UI components
- [ ] Add integration tests for user flows
- [ ] Test on various devices and screen sizes
- [ ] AR functionality testing on real devices

#### Accessibility
- [ ] Add screen reader support
- [ ] Implement proper color contrast
- [ ] Add accessibility labels for AR elements
- [ ] Test with accessibility tools

#### Legal & Compliance
- [ ] Add privacy policy and terms of service
- [ ] Implement GDPR compliance
- [ ] Add data handling disclosures
- [ ] Include proper licenses for 3D models

## 🐛 Troubleshooting

### Common Issues

1. **QR Scanner Not Working**
   - Check camera permissions
   - Ensure proper lighting
   - Verify QR code contains valid URL

2. **AR Mode Not Available**
   - Ensure device supports AR (ARCore/ARKit)
   - Check browser compatibility
   - Verify HTTPS connection

3. **3D Models Not Loading**
   - Check internet connection
   - Verify model URLs are accessible
   - Check browser console for errors

4. **Build Errors**
   - Run `flutter clean` and `flutter pub get`
   - Check for missing dependencies
   - Verify platform-specific configurations

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📞 Support

For questions and support:
- Create an issue in the GitHub repository
- Check the troubleshooting section above
- Review the documentation for common solutions

---

**Note**: This is a demo implementation. For production use, complete the items in the "What Must Be Done Manually Later" section.
