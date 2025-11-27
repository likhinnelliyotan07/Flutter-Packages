# FireChat Flutter

A comprehensive Firebase-based chat application similar to WhatsApp/Instagram, built with Flutter using Clean Architecture and BLoC state management.

## Features

### Authentication
- ✅ Email/Password sign up and sign in
- ✅ Google Sign In
- ✅ Apple Sign In
- ✅ Password reset

### Profile
- ✅ Instagram-style profile section
- ✅ Upload profile photos
- ✅ Upload cover photos
- ✅ View photos and videos
- ✅ Bio, phone, email display
- ✅ Friends and followers count

### Chat Features
- ✅ Chat listing
- ✅ Real-time messaging
- ✅ Send text messages
- ✅ Reply to messages
- ✅ Upload images
- ✅ Upload videos
- ✅ Upload documents
- ✅ Delete messages
- ✅ Delete chats
- ✅ Read receipts
- ✅ Typing indicators
- ✅ Online status
- ✅ Call functionality (voice/video)

### Stories
- ✅ Create stories (images/videos)
- ✅ View friends' stories
- ✅ Story expiration (24 hours)
- ✅ Story viewers

### Friends
- ✅ Add friends
- ✅ Accept/reject friend requests
- ✅ Remove friends
- ✅ Search users

### Customization
- ✅ Centralized settings via `FireChatSettings`
- ✅ Customizable theme colors
- ✅ Customizable text styles
- ✅ View visibility controls
- ✅ Profile customization options
- ✅ Chat bubble customization
- ✅ Default theme support

## Architecture

The project follows **Clean Architecture** principles with three main layers:

1. **Domain Layer** (`lib/domain/`)
   - Entities
   - Repository interfaces
   - Use cases

2. **Data Layer** (`lib/data/`)
   - Models
   - Repository implementations
   - Data sources (Firebase)

3. **Presentation Layer** (`lib/presentation/`)
   - BLoC (state management)
   - Pages/Screens
   - Widgets

## Setup

### Prerequisites
- Flutter SDK (3.10.0 or higher)
- Firebase project configured
- Google Sign-In configured (for Google authentication)
- Apple Sign-In configured (for Apple authentication on iOS)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd firechat_flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Ensure `google-services.json` is in `android/app/`
   - Ensure `GoogleService-Info.plist` is in `ios/Runner/`
   - Firebase options are already configured in `lib/firebase_options.dart`

4. Run the app:
```bash
flutter run
```

## Customization

All customization is done through `lib/core/config/fire_chat_settings.dart`. This single file controls:

### Theme Colors
```dart
FireChatSettings.instance.primaryColor = Colors.blue;
FireChatSettings.instance.backgroundColor = Colors.white;
// ... more color options
```

### Text Styles
```dart
FireChatSettings.instance.appBarTitleFontSize = 24;
FireChatSettings.instance.chatMessageFontSize = 16;
// ... more text style options
```

### View Visibility
```dart
FireChatSettings.instance.showProfileSection = true;
FireChatSettings.instance.showStoriesSection = true;
FireChatSettings.instance.showCallButton = true;
// ... more visibility options
```

### Profile Customization
```dart
FireChatSettings.instance.showProfileBio = true;
FireChatSettings.instance.showProfilePhone = true;
FireChatSettings.instance.allowProfilePhotoEdit = true;
// ... more profile options
```

### Chat Customization
```dart
FireChatSettings.instance.showReadReceipts = true;
FireChatSettings.instance.showTypingIndicator = true;
FireChatSettings.instance.chatBubbleMaxWidth = 300.0;
// ... more chat options
```

### Using Default Settings
```dart
FireChatSettings.instance.useDefaultSettings = true;
```

### Applying Custom Settings
```dart
FireChatSettings.instance.applyCustomSettings(
  primaryColor: Colors.purple,
  secondaryColor: Colors.pink,
  backgroundColor: Colors.grey[100]!,
  // ... more custom settings
);
```

## Project Structure

```
lib/
├── core/
│   ├── config/
│   │   └── fire_chat_settings.dart    # Central configuration
│   └── di/
│       └── injection_container.dart   # Dependency injection
├── data/
│   ├── datasources/                   # Firebase data sources
│   ├── models/                        # Data models
│   └── repositories/                 # Repository implementations
├── domain/
│   ├── entities/                      # Business entities
│   ├── repositories/                  # Repository interfaces
│   └── usecases/                      # Use cases
└── presentation/
    ├── bloc/                          # BLoC state management
    └── pages/                         # UI screens
        ├── auth/                      # Authentication screens
        ├── chats/                     # Chat screens
        ├── profile/                   # Profile screens
        ├── stories/                   # Story screens
        └── home/                      # Home screen
```

## Firebase Collections Structure

### Users
```
users/{userId}
  - uid
  - email
  - displayName
  - photoUrl
  - phoneNumber
  - bio
  - isOnline
  - lastSeen
  - friends: [userId1, userId2, ...]
  - friendRequests: [userId1, userId2, ...]
  - createdAt
  - updatedAt
```

### Chats
```
chats/{chatId}
  - id
  - name (for groups)
  - photoUrl
  - participants: [userId1, userId2, ...]
  - isGroup
  - lastMessageId
  - lastMessage
  - lastMessageTime
  - unreadCount
  - readReceipts: {userId: timestamp}
  - createdAt
  - updatedAt
  
chats/{chatId}/messages/{messageId}
  - id
  - chatId
  - senderId
  - receiverId (for 1-on-1)
  - groupId (for groups)
  - content
  - type (text, image, video, document)
  - status (sending, sent, delivered, read)
  - mediaUrl
  - thumbnailUrl
  - fileName
  - fileSize
  - replyToMessageId
  - timestamp
  - editedAt
  - isDeleted
```

### Stories
```
stories/{storyId}
  - id
  - userId
  - userName
  - userPhotoUrl
  - type (image, video)
  - mediaUrl
  - thumbnailUrl
  - caption
  - createdAt
  - expiresAt
  - viewers: [userId1, userId2, ...]
  
stories/{storyId}/views/{userId}
  - userId
  - userName
  - userPhotoUrl
  - viewedAt
```

## Dependencies

- `firebase_core` - Firebase core
- `firebase_auth` - Authentication
- `cloud_firestore` - Database
- `firebase_storage` - File storage
- `flutter_bloc` - State management
- `equatable` - Value equality
- `google_sign_in` - Google authentication
- `sign_in_with_apple` - Apple authentication
- `image_picker` - Image/video selection
- `file_picker` - Document selection
- `cached_network_image` - Image caching
- `timeago` - Relative time formatting
- `flutter_webrtc` - Voice/video calls
- And more...

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.
