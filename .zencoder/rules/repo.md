---
description: Repository Information Overview
alwaysApply: true
---

# Winga E-commerce Flutter UI Information

## Summary
A Flutter-based e-commerce application for Winga, a Tanzanian e-commerce platform. The project provides a comprehensive mobile-first shopping experience with features including user authentication, product browsing, cart management, checkout process, and order tracking. The UI has been customized with Winga's green branding and Tanzania-specific content.

## Structure
- **lib/**: Contains all Dart source code for the application
  - **components/**: Reusable UI components
  - **models/**: Data models for products and categories
  - **route/**: Navigation and routing configuration
  - **screens/**: All application screens organized by feature
  - **theme/**: Theme configuration and styling
- **assets/**: Static resources including images, icons, and fonts
- **android/**, **ios/**, **web/**, **linux/**, **macos/**, **windows/**: Platform-specific code

## Language & Runtime
**Language**: Dart
**Flutter SDK**: >=3.2.0 <4.0.0
**Build System**: Flutter build system
**Package Manager**: pub (Flutter/Dart package manager)

## Dependencies
**Main Dependencies**:
- flutter_svg: ^2.0.10+1 (SVG rendering)
- cached_network_image: ^3.2.0 (Image caching)
- flutter_rating_bar: ^4.0.1 (Rating UI)
- provider: ^6.1.2 (State management)
- animations: ^2.0.11 (Advanced animations)
- intl: ^0.20.2 (Internationalization)
- http: ^1.2.1 (HTTP requests)

**Development Dependencies**:
- flutter_test (Testing framework)
- flutter_lints: ^4.0.0 (Linting rules)

## Build & Installation
```bash
# Get dependencies
flutter pub get

# Run in development mode
flutter run

# Build for production (Android)
flutter build apk --release

# Build for production (iOS)
flutter build ios --release
```

## Key Features
- User authentication (login/signup)
- Product browsing and search
- Shopping cart management
- Checkout process
- Order tracking
- User profile management
- Product reviews and ratings
- Wishlist/bookmarks
- Mobile money payment integration (M-Pesa, Tigo Pesa, Airtel Money)

## UI Components
- Custom theme with Winga green color scheme
- Tanzania-specific onboarding screens
- Product cards and listings
- Custom form elements
- Navigation components
- Order status indicators
- Review components

## Customization
The application has been rebranded from a generic e-commerce template to Winga's Tanzania-specific branding:
- Primary color changed to Winga green (0xFF00A651)
- Onboarding content updated with Tanzania-specific messaging
- References to local payment methods and delivery services
- Template marketing references removed
- Product images marked for replacement with Tanzanian products

## Testing
**Framework**: flutter_test
**Test Location**: test/widget_test.dart
**Run Command**:
```bash
flutter test
```