# Contributing to Svenson AI iOS App

Thank you for your interest in contributing to Svenson AI! This document provides guidelines and information for contributors.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Process](#development-process)
- [Coding Standards](#coding-standards)
- [Submitting Changes](#submitting-changes)
- [Issue Reporting](#issue-reporting)

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code.

### Our Standards

- **Be respectful** and inclusive
- **Be collaborative** and constructive
- **Focus on what is best** for the community
- **Show empathy** towards other community members

## Getting Started

### Prerequisites

- macOS with Xcode 15.0+
- iOS development experience
- Familiarity with SwiftUI and iOS frameworks
- Knowledge of Git and GitHub workflows

### Development Setup

1. **Fork the repository** on GitHub
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/YOUR_USERNAME/Svenson_IOSApp.git
   cd Svenson_IOSApp
   ```
3. **Install dependencies**:
   ```bash
   pod install
   ```
4. **Open the workspace**:
   ```bash
   open Svenson.xcworkspace
   ```
5. **Build and run** the project to ensure everything works

### Project Structure

Familiarize yourself with the project structure:

- `Svenson/Code/Features/` - Feature modules (Auth, Chat, User, etc.)
- `Svenson/Code/Utilities/` - Shared utilities and helpers
- `Svenson/Resources/` - Assets, fonts, and localization files
- `Tests/` - Unit and UI tests

## Development Process

### Branching Strategy

- **main** - Production-ready code
- **feature/feature-name** - New features
- **bugfix/issue-description** - Bug fixes
- **hotfix/critical-fix** - Critical production fixes

### Workflow

1. **Create a new branch** from `main`:

   ```bash
   git checkout main
   git pull origin main
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following our coding standards

3. **Test thoroughly**:

   - Run the app on different devices/simulators
   - Test edge cases
   - Ensure existing functionality isn't broken

4. **Commit your changes**:

   ```bash
   git add .
   git commit -m "Add: Brief description of your changes"
   ```

5. **Push to your fork**:

   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create a Pull Request** on GitHub

## Coding Standards

### Swift Style Guide

We follow the [Swift API Design Guidelines](https://swift.org/documentation/api-design-guidelines/) and use SwiftLint for enforcement.

#### Key Points:

- **Naming**: Use clear, descriptive names
- **Functions**: Prefer verb phrases for functions
- **Properties**: Use noun phrases for properties
- **Comments**: Write clear, concise comments for complex logic

#### Example:

```swift
// Good
func fetchUserProfile() async throws -> User {
    // Implementation
}

// Avoid
func getUserStuff() -> Any {
    // Implementation
}
```

### SwiftUI Best Practices

- **Break down complex views** into smaller, reusable components
- **Use `@StateObject` for view models** in the view that creates them
- **Use `@ObservedObject`** when passing view models down
- **Prefer `@Environment`** for app-wide dependencies

### Architecture Patterns

- **MVVM**: Use View Models for business logic
- **Single Responsibility**: Each class/struct should have one responsibility
- **Dependency Injection**: Use dependency injection for testability

### Code Organization

```swift
// MARK: - Properties
@StateObject private var viewModel = ViewModel()

// MARK: - Body
var body: some View {
    // View implementation
}

// MARK: - Private Methods
private func setupView() {
    // Implementation
}
```

## Submitting Changes

### Pull Request Guidelines

1. **Descriptive Title**: Use a clear, descriptive title
2. **Detailed Description**: Explain what your changes do and why
3. **Link Issues**: Reference any related issues
4. **Screenshots**: Include screenshots for UI changes
5. **Testing**: Describe how you tested your changes

#### Pull Request Template:

```markdown
## Description

Brief description of changes

## Type of Change

- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing

- [ ] Tested on iPhone simulator
- [ ] Tested on iPad simulator
- [ ] Tested on physical device
- [ ] Unit tests added/updated

## Screenshots

(Include screenshots for UI changes)
```

### Review Process

1. **Automated Checks**: SwiftLint and other checks must pass
2. **Code Review**: At least one maintainer will review your PR
3. **Testing**: Ensure your changes work as expected
4. **Approval**: Once approved, a maintainer will merge your PR

## Issue Reporting

### Before Creating an Issue

1. **Search existing issues** to avoid duplicates
2. **Check the documentation** for solutions
3. **Ensure you're using the latest version**

### Creating Good Issues

#### Bug Reports

```markdown
**Describe the bug**
A clear description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:

1. Go to '...'
2. Tap on '....'
3. See error

**Expected behavior**
What you expected to happen.

**Screenshots**
If applicable, add screenshots.

**Environment:**

- Device: [e.g. iPhone 15 Pro]
- iOS Version: [e.g. 17.0]
- App Version: [e.g. 1.0.0]
```

#### Feature Requests

```markdown
**Is your feature request related to a problem?**
A clear description of what the problem is.

**Describe the solution you'd like**
A clear description of what you want to happen.

**Additional context**
Any other context or screenshots about the feature request.
```

## Development Guidelines

### Performance

- **Profile your code** using Instruments
- **Avoid unnecessary work** in view updates
- **Optimize images** and assets
- **Use lazy loading** where appropriate

### Accessibility

- **Support VoiceOver** and other accessibility features
- **Use semantic labels** for UI elements
- **Ensure proper contrast** ratios
- **Test with accessibility features** enabled

### Localization

- **Use `Localizable.xcstrings`** for all user-facing strings
- **Test with different languages** and regions
- **Consider text expansion** for different languages
- **Use proper date/number formatting**

### Security

- **Never commit sensitive data** (API keys, passwords, etc.)
- **Use proper authentication** and authorization
- **Validate all user inputs**
- **Follow iOS security best practices**

## Getting Help

- **Documentation**: Check the README and code comments
- **Issues**: Search existing issues or create a new one
- **Discussions**: Use GitHub Discussions for questions
- **Code Review**: Ask for feedback on your pull requests

## Recognition

Contributors will be recognized in:

- GitHub contributors list
- Release notes for significant contributions
- Special mentions for outstanding contributions

Thank you for contributing to Svenson AI! 🚀
