# Google Drive Image Upload & Retrieve

Flutter app to upload and retrieve images from Google Drive.

## Setup Instructions

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Configure Google Sign-In

#### For Android:
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable **Google Drive API**
4. Go to **Credentials** → **Create Credentials** → **OAuth 2.0 Client ID**
5. Select **Android** as application type
6. Get your SHA-1 fingerprint:
   ```bash
   keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
   ```
7. Enter package name: `com.example.upload_retrive_data_google_drive`
8. Enter SHA-1 fingerprint
9. Download the `google-services.json` (optional, not required for this setup)

#### For iOS:
1. In Google Cloud Console, create **iOS** OAuth client
2. Enter bundle ID: `com.example.uploadRetriveDataGoogleDrive`
3. Download the config file
4. Add the reversed client ID to `ios/Runner/Info.plist`:
   ```xml
   <key>CFBundleURLTypes</key>
   <array>
       <dict>
           <key>CFBundleTypeRole</key>
           <string>Editor</string>
           <key>CFBundleURLSchemes</key>
           <array>
               <string>YOUR_REVERSED_CLIENT_ID</string>
           </array>
       </dict>
   </array>
   ```

### 3. Run the App
```bash
flutter run
```

## Features
- ✅ Google Sign-In authentication
- ✅ Upload images from gallery
- ✅ List all images from Google Drive
- ✅ Delete images
- ✅ View image thumbnails

## Usage
1. Tap "Sign in with Google"
2. Grant permissions for Google Drive access
3. Tap the + button to upload images
4. View uploaded images in grid
5. Tap delete icon to remove images
