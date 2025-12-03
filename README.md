# Khutbah Finder Mobile App

A Flutter mobile application for finding, browsing, and listening to Islamic khutbahs (sermons) with multilingual support, semantic search, and AI-powered features.

## Features

### User Features
- **Authentication**: Email/password registration and login with persistent sessions
- **Intelligent Search**: Semantic search powered by FastAPI backend
- **Browse & Filter**: Filter khutbahs by mosque, speaker, and date
- **Multilingual Support**: 11 languages (Arabic, English, Urdu, Indonesian, Bengali, Turkish, Malay, French, Persian, Hausa, Pashto)
- **RTL Support**: Full right-to-left text support for Arabic and other RTL languages
- **TTS Audio Playback**: On-demand text-to-speech generation and playback
- **AI Summaries**: Generate summaries using Gemini 2.5 Flash
- **Bookmarking**: Save favorite khutbahs
- **Offline Access**: Cache khutbahs and audio for offline use
- **Sharing**: Share khutbahs via messaging and social apps

### Admin Features
- **Upload Khutbahs**: Add new khutbahs with Arabic text and metadata
- **Manage Translations**: Add translations for multiple languages
- **Approval System**: Approve/unapprove khutbahs for public visibility
- **Search Index Management**: Rebuild semantic search index

## Architecture

### Tech Stack
- **Frontend**: Flutter (Dart)
- **State Management**: Provider
- **Backend Services**:
  - Firebase Authentication
  - Cloud Firestore
  - FastAPI (for TTS, summaries, semantic search)

### Project Structure
```
lib/
├── config/           # App configuration
├── constants/        # Constants (languages, etc.)
├── models/           # Data models
├── providers/        # State management (Provider)
├── screens/          # UI screens
│   ├── admin/       # Admin panel screens
│   ├── auth/        # Authentication screens
│   ├── browse/      # Browse screen
│   ├── details/     # Khutbah details screen
│   ├── home/        # Home screen
│   ├── search/      # Search screen
│   └── settings/    # Settings screen
└── services/        # Business logic services
    ├── api_service.dart
    ├── audio_service.dart
    ├── auth_service.dart
    ├── firestore_service.dart
    └── local_storage_service.dart
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Firebase project with Authentication and Firestore enabled
- FastAPI backend running (for TTS, summaries, semantic search)

### Installation

1. **Clone the repository**
   ```bash
   cd khutbah_finder
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Ensure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are in place
   - Firebase options are already configured in `lib/firebase_options.dart`

4. **Configure API Base URL**
   - Update `lib/config/app_config.dart` with your FastAPI backend URL
   - Or update `lib/services/api_service.dart` directly

5. **Set up Firestore Collections**
   - Create collection `khutbahs` with documents containing:
     - `title` (string)
     - `text` (string, Arabic)
     - `translations` (map of language codes to `{title, text}`)
     - `mosque` (string)
     - `date` (timestamp)
     - `speaker` (string)
     - `isApproved` (boolean)
   - Create collection `users` with user profiles
   - Create collection `admins` with admin user IDs (optional, for admin access)

6. **Run the app**
   ```bash
   flutter run
   ```

## FastAPI Backend Endpoints

The app expects the following endpoints:

### POST /search
Semantic search for khutbahs
```json
{
  "query": "search query",
  "top_k": 5
}
```

Response:
```json
{
  "results": [
    {
      "id": "khutbah_id",
      "score": 0.95
    }
  ]
}
```

### POST /tts
Generate TTS audio
```json
{
  "text": "text to convert",
  "language": "en"
}
```

Response:
```json
{
  "audio_url": "https://..."
}
```

### POST /generate-summary
Generate AI summary
```json
{
  "text": "khutbah text",
  "language": "en"
}
```

Response:
```json
{
  "summary": "generated summary"
}
```

### POST /rebuild-index
Rebuild semantic search index (Admin only)

## Configuration

### Supported Languages
- Arabic (ar)
- English (en)
- Urdu (ur)
- Indonesian (id)
- Bengali (bn)
- Turkish (tr)
- Malay (ms)
- French (fr)
- Persian (fa)
- Hausa (ha)
- Pashto (ps)

### Admin Access
To grant admin access, add the user's UID to the `admins` collection in Firestore:
```javascript
// In Firestore console
admins/{uid} = { exists: true }
```

## Dependencies

Key dependencies:
- `firebase_core`, `firebase_auth`, `cloud_firestore` - Firebase services
- `provider` - State management
- `http`, `dio` - HTTP client
- `just_audio` - Audio playback
- `shared_preferences` - Local storage
- `share_plus` - Sharing functionality
- `intl` - Internationalization

## Development Notes

- Authentication state persists automatically (Firebase handles this)
- Only approved khutbahs (`isApproved == true`) are shown to users
- TTS audio is cached locally for offline playback
- RTL languages automatically switch text direction
- Admin panel is accessible only to users in the `admins` collection

## License

This project is private and not intended for public distribution.
