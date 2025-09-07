# Svenson AI - iOS App

An iOS application for creating and chatting with AI assistants, built with SwiftUI.

## Features

- 🤖 **AI Assistants**: Create and interact with various AI assistants
- 💬 **Real-time Chat**: Streaming chat interface with AI responses
- 🔐 **Multiple Authentication**: Sign in with Apple, Google, or email/password
- 👤 **User Profiles**: Manage your account and preferences
- 🌍 **Localization**: Multi-language support
- 🎨 **Modern UI**: Built with SwiftUI and custom design system

## Screenshots

_Add screenshots of your app here_

## Requirements

- iOS 15.0+
- Xcode 15.0+
- CocoaPods

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/hopkins385/Svenson_IOSApp.git
cd Svenson_IOSApp
```

### 2. Install Dependencies

```bash
pod install
```

### 3. Open Workspace

```bash
open Svenson.xcworkspace
```

### 4. Configuration

#### Google Sign-In Setup

1. Create a project in the [Google Cloud Console](https://console.cloud.google.com/)
2. Enable the Google Sign-In API
3. Download the `GoogleService-Info.plist` file
4. Add it to your Xcode project
5. Configure your URL scheme in the app's Info.plist

#### API Configuration

The app connects to a backend API. You'll need to:

1. Set up your own backend API server
2. Update the API endpoint in `NetworkManager.swift`:
   ```swift
   components.host = "your-api-domain.com" // Replace api.svenson.ai
   ```

#### Environment Setup

Create your own configuration:

1. Update `ConfigService.swift` with your API settings
2. Ensure all third-party service configurations are properly set up

## Project Structure

```
Svenson/
├── Code/
│   ├── Features/           # Feature-specific modules
│   │   ├── Auth/          # Authentication
│   │   ├── Chat/          # Chat functionality
│   │   ├── User/          # User profile management
│   │   ├── Home/          # Home screen
│   │   └── Common/        # Shared components
│   └── Utilities/         # Helper classes and utilities
├── Resources/             # Assets, fonts, localization
├── Config/               # Configuration files
└── Preview Content/      # SwiftUI preview assets
```

## Architecture

The app follows MVVM architecture with:

- **SwiftUI** for the user interface
- **Combine** for reactive programming
- **URLSession** for networking
- **Keychain** for secure storage
- **CocoaPods** for dependency management

## Key Dependencies

- **GoogleSignIn**: Google authentication
- **SwiftLint**: Code style and quality enforcement

## Development

### Code Style

The project uses SwiftLint for code style enforcement. Configuration is in `Config/.swiftlint.yml`.

### Localization

String localization is handled through `Localizable.xcstrings`. To add new languages:

1. Add your language in Xcode project settings
2. Update the `Localizable.xcstrings` file

### Building

1. Open `Svenson.xcworkspace` in Xcode
2. Select your target device or simulator
3. Build and run (⌘+R)

## API Integration

The app communicates with a REST API for:

- User authentication
- Chat messages
- User profile management

### Authentication Flow

1. User signs in through Apple, Google, or email/password
2. App receives JWT tokens (access + refresh)
3. Tokens are securely stored in Keychain
4. API requests include Bearer token authentication
5. Automatic token refresh on expiration

### Network Layer

- **ApiManager**: Main networking class with authentication
- **AuthManager**: Handles token management and refresh
- **FetchStream**: Handles streaming responses for chat

## Contributing

We welcome contributions! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting pull requests.

### Development Setup

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run SwiftLint to ensure code quality
5. Submit a pull request

## Security

- User credentials are stored securely in iOS Keychain
- API tokens are automatically refreshed
- No sensitive data is logged or stored insecurely

**Important**: Before running the app, ensure you have:

- Set up your own backend API
- Configured authentication providers (Google, Apple)
- Removed any hardcoded sensitive information

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

If you encounter any issues or have questions:

1. Check the [Issues](https://github.com/hopkins385/Svenson_IOSApp/issues) page
2. Create a new issue if your problem isn't already reported
3. Provide detailed information about your setup and the issue

## Acknowledgments

- Built with SwiftUI
- Uses Google Sign-In SDK
- Follows iOS design guidelines
- Inspired by modern AI assistant interfaces

---

**Note**: This is an open-source version of the Svenson AI iOS app. You'll need to set up your own backend services and API keys to run the app successfully.
