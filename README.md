# 🌙 QARI - Quran Learning & Recitation App

<div align="center">

[![Flutter](https://img.shields.io/badge/Flutter-3.10-blue.svg)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android%20%7C%20Web%20%7C%20Windows%20%7C%20macOS%20%7C%20Linux-informational)](https://flutter.dev)

**A modern, feature-rich mobile application for learning and reciting the Quran with AI-powered assistance and multi-language support**

[Features](#features) • [Tech Stack](#tech-stack) • [Installation](#installation) • [Usage](#usage) • [Architecture](#architecture)

</div>

---

## 📖 Overview

**QARI** is a comprehensive Quran learning platform built with Flutter that combines traditional Islamic education with modern technology. The application provides an intuitive interface for Quranic recitation, learning, and community engagement across 11+ languages.

Whether you're a beginner starting your Quranic journey or an advanced learner seeking to refine your recitation, QARI offers personalized learning experiences, progress tracking, and community features to support your spiritual growth.

---

## ✨ Key Features

### 📚 Core Learning Features
- **Quran Recitation** - Interactive Quranic text with audio recitation
- **Memorization Progress** - Track your memorization journey with detailed progress analytics
- **Speech Recognition** - AI-powered recitation feedback and evaluation
- **Audio Playback** - High-quality audio with adjustable playback speed and controls
- **Multi-Language Support** - Full support for 11 languages:
  - 🇬🇧 English, 🇸🇦 Arabic, 🇫🇷 French, 🇪🇸 Spanish
  - 🇵🇰 Urdu, 🇨🇳 Chinese, 🇹🇷 Turkish, 🇷🇺 Russian
  - 🇮🇹 Italian, 🇵🇹 Portuguese, 🇩🇪 German

### 👥 Community & Social
- **Community Features** - Connect with other learners and share progress
- **Leaderboard** - Compete and motivate with global rankings
- **User Profiles** - Personalized learning profiles and achievements

### 🎨 User Experience
- **Theme Support** - Dark and light theme options for comfortable reading
- **Responsive Design** - Seamless experience across all platforms
- **Intuitive Navigation** - Clean, user-friendly interface design
- **Real-time Notifications** - Stay updated with personalized notifications

### 🔧 Advanced Features
- **Firebase Integration** - Cloud synchronization and push notifications
- **Offline Support** - Access content without internet connection
- **Local Preferences** - Save reading preferences and progress locally

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: Flutter 3.10+
- **UI Components**: Material Design
- **State Management**: Flutter Riverpod
- **Localization**: flutter_localizations & intl

### Backend & Services
- **Cloud Services**: Firebase (Authentication, Messaging, Cloud Storage)
- **Networking**: Dio (HTTP client)
- **Audio Processing**: just_audio, record
- **Speech Recognition**: speech_to_text

### Platform Support
- ✅ **iOS** (Native Support)
- ✅ **Android** (Native Support)
- ✅ **Web** (Flutter Web)
- ✅ **macOS** (Desktop)
- ✅ **Linux** (Desktop)
- ✅ **Windows** (Desktop)

### Development Tools
- **Package Management**: Pub/Flutter
- **Linting**: flutter_lints
- **Permissions**: permission_handler

---

## 📦 Project Architecture

```
lib/
├── main.dart                 # App entry point with Firebase initialization
├── app.dart                  # Root app widget with theme & localization
├── app_start.dart            # App startup logic and navigation
├── firebase_options.dart     # Firebase configuration
│
├── core/                     # Core functionality & utilities
│   ├── localization/         # Multi-language support
│   ├── network/              # API client & networking
│   ├── services/             # Business logic services
│   ├── theme/                # Dark/Light themes
│   └── utils/                # Helper utilities
│
└── features/                 # Feature modules
    ├── auth/                 # Authentication & onboarding
    ├── home/                 # Home screen & dashboard
    ├── quran/                # Quran reading & recitation
    ├── progress/             # Progress tracking & analytics
    ├── leaderboard/          # Rankings & achievements
    ├── community/            # Community features
    ├── notifications/        # Notification management
    ├── user/                 # User profile & settings
    └── onboarding/           # First-time user experience
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed:
- **Flutter SDK**: ^3.10.7 ([Download](https://flutter.dev/docs/get-started/install))
- **Dart**: Included with Flutter
- **Git**: For version control
- **IDE**: Android Studio, VS Code, or Xcode

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/qari.git
   cd qari
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase** (Optional for full features)
   - Create a Firebase project at [firebase.google.com](https://firebase.google.com)
   - Download `GoogleService-Info.plist` (iOS) and `google-services.json` (Android)
   - Place files in appropriate directories:
     - iOS: `ios/Runner/`
     - Android: `android/app/`

4. **Run the app**
   ```bash
   # For development
   flutter run

   # For production build
   flutter run --release

   # For specific platform
   flutter run -d chrome           # Web
   flutter run -d linux            # Linux desktop
   flutter run -d windows          # Windows desktop
   flutter run -d macos            # macOS desktop
   ```

---

## 📱 Usage

### First Launch
1. **Onboarding** - Complete the welcome flow and select your preferred language
2. **Setup** - Configure notification preferences and learning goals
3. **Start Learning** - Begin exploring Quranic content

### Main Features
- **Quran Section** - Browse and read Quranic text with audio
- **Progress Page** - View your learning statistics and achievements
- **Leaderboard** - Check your ranking and compete with others
- **Community** - Engage with other learners
- **Settings** - Customize theme, language, and preferences
- **Notifications** - Receive personalized learning reminders

---

## 🏗️ Architecture & Design Patterns

### State Management with Riverpod
- Reactive state management for UI updates
- Provider-based dependency injection
- Separation of business logic from UI

### Multi-language Implementation
- JSON-based translation files
- Runtime language switching
- RTL (Right-to-Left) support for Arabic and Urdu

### Theme System
- Centralized theme configuration
- Light and dark mode support
- Easy customization through theme files

### Feature-Based Structure
- Modular architecture for scalability
- Independent feature modules
- Clear separation of concerns

---

## 📲 Supported Languages

| Language | Code | Status |
|----------|------|--------|
| English | en | ✅ |
| العربية (Arabic) | ar | ✅ |
| Français (French) | fr | ✅ |
| Español (Spanish) | es | ✅ |
| اردو (Urdu) | ur | ✅ |
| 中文 (Chinese) | zh | ✅ |
| Türkçe (Turkish) | tr | ✅ |
| Русский (Russian) | ru | ✅ |
| Italiano (Italian) | it | ✅ |
| Português (Portuguese) | pt | ✅ |
| Deutsch (German) | de | ✅ |

---

## 🔐 Permissions

The app requests the following permissions:

| Permission | Purpose |
|-----------|---------|
| Microphone | Speech recognition for recitation feedback |
| Storage | Save learning progress and media files |
| Camera | User profile pictures |
| Audio | Quran recitation playback |
| Network | Firebase synchronization |

---

## 📝 Development Guidelines

### Code Style
- Follow Dart style guide recommendations
- Use meaningful variable and function names
- Add comments for complex logic

### Testing
```bash
# Run tests
flutter test

# Run specific test
flutter test test/widget_test.dart

# Generate coverage report
flutter test --coverage
```

### Building for Release
```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## 📄 Project Structure Details

### Dependencies Highlights
- **flutter_riverpod**: State management
- **firebase_core & firebase_messaging**: Cloud services & notifications
- **speech_to_text**: AI-powered recitation analysis
- **just_audio**: Audio playback
- **shared_preferences**: Local data persistence
- **dio**: Network requests
- **flutter_local_notifications**: Local notifications
- **intl**: Internationalization

---

## 🤝 Contributing

We welcome contributions! To contribute:

1. Fork the repository
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

Please ensure your code follows our style guidelines and includes appropriate tests.

---

## 📞 Support & Contact

For issues, questions, or suggestions:
- **GitHub Issues**: [Report an issue](https://github.com/your-username/qari/issues)
- **Email**: contact@qari-app.com
- **Documentation**: [Full Documentation](https://docs.qari-app.com)

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Developer

**MD. ABDUL HAMIM LEON**  
*Flutter Developer | AI | Automation | Django Engineering*

Building smart mobile applications powered by AI & scalable backend systems

### Connect & Follow
- 🌐 **Personal Portfolio**: https://hamim-info.vercel.app/
- 💼 **For Business Inquiry**: https://devengine-three.vercel.app/
- 💻 **GitHub**: [GitHub Profile](https://github.com/your-username)
- 📧 **Email**: contact@hamim-info.dev

---

<div align="center">

**Made with ❤️ by MD. ABDUL HAMIM LEON**

*Spreading Islamic knowledge through technology*

⭐ If you find QARI helpful, please consider giving it a star on GitHub! ⭐

</div>
