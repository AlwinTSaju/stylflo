# STYLFLO Project Documentation

## Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [Getting Started](#getting-started)
4. [Feature Documentation](#feature-documentation)
5. [Development Guide](#development-guide)
6. [API Reference](#api-reference)
7. [Testing Guide](#testing-guide)
8. [Deployment](#deployment)

---

## Project Overview

### Purpose

STYLFLO is an intelligent outfit recommendation system that uses AI to help users select clothing based on:
- **Emotional State**: Mood detection via selfie analysis
- **Fabric Comfort**: Fabric type and comfort level preferences
- **Style Preferences**: User wardrobe and trend analysis

### Tech Stack

**Frontend:**
- Flutter/Dart
- Provider (State Management)
- GoRouter (Navigation)
- Google Fonts (Typography)
- Firebase (Authentication)

**Backend:**
- Python 3.8+
- Flask/FastAPI
- SQLAlchemy (ORM)
- Firebase (Firestore, Storage)
- JWT (Authentication)

---

## Architecture

### Clean Architecture Pattern

The project follows Clean Architecture principles:

```
presentation/  → Domain/Entities  → Data/Repositories
   (UI)              (Business)         (Database/API)
```

### Project Layers

1. **Presentation Layer** (`features/*/presentation/`)
   - Screens (UI components)
   - Providers (State management)
   - Widgets (Reusable UI components)

2. **Domain Layer** (`features/*/domain/`)
   - Entities (Business logic models)
   - Use cases (Business rules)
   - Repositories (Abstract interfaces)

3. **Data Layer** (`features/*/data/`)
   - Repository implementations
   - API clients
   - Local storage
   - Models

4. **Core Layer** (`core/`)
   - Navigation routing
   - Theme configuration
   - Constants
   - Utilities

5. **Shared Layer** (`shared/`)
   - Reusable models
   - Common services
   - Shared widgets

---

## Getting Started

### Prerequisites

```bash
# Check Flutter version
flutter --version

# Check Dart version
dart --version

# Check Python version
python --version
```

### Frontend Setup

```bash
# 1. Navigate to project directory
cd stylflo

# 2. Get Flutter dependencies
flutter pub get

# 3. Generate necessary code
flutter pub run build_runner build

# 4. Run on device/emulator
flutter run

# 5. Run on web
flutter run -d chrome

# 6. Build for production
flutter build apk      # Android APK
flutter build ios      # iOS app
flutter build web      # Web app
```

### Backend Setup

```bash
# 1. Navigate to backend directory
cd backend

# 2. Create virtual environment
python -m venv venv

# 3. Activate virtual environment
source venv/bin/activate  # macOS/Linux
# or
venv\Scripts\activate     # Windows

# 4. Install dependencies
pip install -r requirements.txt

# 5. Create .env file
cp .env.example .env

# 6. Initialize database
flask db upgrade

# 7. Run development server
python sample_app.py

# 8. Server runs at http://localhost:5000
```

---

## Feature Documentation

### 1. Authentication Module

**Files:**
- `features/auth/presentation/screens/login_screen.dart`
- `features/auth/presentation/screens/register_screen.dart`
- `features/auth/presentation/providers/auth_provider.dart`
- `shared/services/auth_service.dart`

**Workflow:**
1. User registers or logs in
2. Credentials validated on backend
3. JWT token returned and stored locally
4. Token included in all authenticated requests
5. Token verified on each request

**Role-Based Access:**
```
Admin → /admin (Dashboard with management options)
Staff → /staff (Trend and data management)
Customer → /customer (Recommendations and wardrobe)
```

### 2. Mood Detection Module

**Files:**
- `features/customer/presentation/screens/mood_detection_screen.dart`
- `shared/models/mood_detection_model.dart`

**Process:**
1. User captures selfie
2. Image sent to backend
3. AI model analyzes facial features
4. Detected mood returned with confidence scores
5. Used to filter outfit recommendations

**Supported Moods:**
- Happy
- Sad
- Neutral
- Angry
- Excited
- Calm
- Confident

### 3. Fabric Identification Module

**Files:**
- `shared/models/clothing_item_model.dart`
- Backend: `/clothing/add` endpoint

**Supported Fabrics:**
- Cotton
- Linen
- Silk
- Wool
- Polyester
- Nylon
- Denim
- Leather
- Cashmere
- Blend

### 4. Recommendation Engine

**Files:**
- `features/customer/presentation/screens/customer_home_screen.dart`
- `shared/models/outfit_recommendation_model.dart`

**Algorithm Inputs:**
1. User's mood (from mood detection)
2. User's wardrobe (clothing items)
3. Fabric preferences and comfort levels
4. Fashion trends
5. Color combinations
6. Season and weather

**Output:**
- Ranked outfit suggestions with confidence scores
- Recommended clothing items
- Dominant fabrics in the outfit

---

## Development Guide

### Adding a New Feature

1. **Create feature directory structure:**
   ```
   features/feature_name/
   ├── data/
   ├── domain/
   └── presentation/
   ```

2. **Define data models:**
   ```dart
   // shared/models/feature_model.dart
   class Feature {
     final String id;
     // ... properties
   }
   ```

3. **Create API service methods:**
   ```dart
   // shared/services/api_service.dart
   Future<Feature?> getFeature(String id) async {
     // Implementation
   }
   ```

4. **Create provider for state management:**
   ```dart
   // features/feature_name/presentation/providers/feature_provider.dart
   class FeatureProvider extends ChangeNotifier {
     // State management logic
   }
   ```

5. **Create UI screens:**
   ```dart
   // features/feature_name/presentation/screens/feature_screen.dart
   class FeatureScreen extends StatefulWidget {
     // UI implementation
   }
   ```

6. **Add route to router:**
   ```dart
   // core/navigation/app_router.dart
   GoRoute(
     path: '/feature',
     builder: (context, state) => const FeatureScreen(),
   )
   ```

### Code Style Guidelines

**Dart:**
```dart
// Use meaningful variable names
const String userName = 'John Doe';

// Use type annotations
List<String> fruits = ['Apple', 'Banana'];

// Use const constructors
const Key key = ValueKey('unique_key');

// Use trailing commas for multiline constructs
Widget build(BuildContext context) {
  return Column(
    children: [
      Text('Item 1'),
      Text('Item 2'),
    ],
  );
}

// Document public APIs
/// Returns the user profile from the server.
/// 
/// Throws [ApiException] if the request fails.
Future<User> getUserProfile() async {
  // Implementation
}
```

**Python:**
```python
# Use type hints
def get_user(user_id: str) -> User:
    """Get user by ID from database."""
    # Implementation

# Use docstrings
class UserService:
    """Service for user-related operations."""
    
    def create_user(self, email: str, password: str) -> User:
        """Create a new user account."""
        # Implementation

# Follow PEP 8
MAX_USERS = 1000
def calculate_score(mood: str, fabrics: List[str]) -> float:
    """Calculate recommendation score."""
    pass
```

---

## API Reference

### Authentication

**Register:**
```
POST /api/v1/auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123",
  "full_name": "John Doe",
  "username": "johndoe"
}
```

**Login:**
```
POST /api/v1/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

See `backend/API_DOCUMENTATION.md` for complete API reference.

---

## Testing Guide

### Testing Strategy

1. **Unit Tests**: Test individual functions and classes
2. **Widget Tests**: Test Flutter UI components
3. **Integration Tests**: Test complete user flows
4. **API Tests**: Test backend endpoints

### Running Tests

```bash
# Flutter tests
flutter test

# Python tests
pytest tests/

# With coverage
flutter test --coverage
pytest --cov=app tests/
```

### Writing Tests

**Flutter Example:**
```dart
void main() {
  group('AuthProvider', () {
    test('login sets user and token', () async {
      final provider = AuthProvider(authService, apiService);
      
      await provider.login(
        email: 'test@example.com',
        password: 'password123',
      );
      
      expect(provider.isAuthenticated, true);
      expect(provider.currentUser, isNotNull);
    });
  });
}
```

**Python Example:**
```python
def test_user_registration():
    """Test user registration endpoint."""
    response = client.post('/api/v1/auth/register', json={
        'email': 'test@example.com',
        'password': 'SecurePass123',
        'full_name': 'Test User',
        'username': 'testuser'
    })
    
    assert response.status_code == 201
    assert response.json['success'] == True
    assert 'token' in response.json
```

---

## Deployment

### Frontend Deployment

**Firebase Hosting:**
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Build Flutter web
flutter build web

# Initialize Firebase
firebase init

# Deploy
firebase deploy
```

**Android Play Store:**
```bash
flutter build appbundle
# Upload to Google Play Console
```

**iOS App Store:**
```bash
flutter build ios
# Upload using Xcode or Transporter
```

### Backend Deployment

**Heroku:**
```bash
# Create Heroku account and install CLI
heroku create stylflo-backend

# Set environment variables
heroku config:set DATABASE_URL=postgresql://...

# Deploy
git push heroku main

# View logs
heroku logs --tail
```

**AWS Elastic Beanstalk:**
```bash
# Install AWS CLI and EB CLI
eb init -p python-3.9 stylflo

# Deploy
eb create stylflo-env
eb deploy
```

---

## Troubleshooting

### Common Issues

**Flutter:**
- `Gradle build failed`: Run `flutter clean && flutter pub get`
- `Firebase not initialized`: Check Firebase config files
- `Slow hot reload`: Increase memory: `flutter run --release`

**Python:**
- `ModuleNotFoundError`: Activate virtual environment
- `Database connection error`: Check DATABASE_URL in .env
- `Port already in use`: Change port: `flask run --port 5001`

---

## Resources

- [Flutter Documentation](https://flutter.dev)
- [Flask Documentation](https://flask.palletsprojects.com)
- [Provider Pattern](https://pub.dev/packages/provider)
- [GoRouter](https://pub.dev/packages/go_router)
- [SQLAlchemy](https://www.sqlalchemy.org)

---

*Last Updated: January 16, 2026*
