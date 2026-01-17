# STYLFLO - Architecture and Design Overview

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     STYLFLO System Architecture                 │
└─────────────────────────────────────────────────────────────────┘

┌────────────────────────────┐
│   Flutter Mobile App       │
│  (iOS, Android, Web)       │
│                            │
│  ┌──────────────────────┐  │
│  │   Presentation      │  │
│  │  (Screens, Widgets) │  │
│  └──────────────────────┘  │
│          ▲                 │
│          │                 │
│  ┌──────────────────────┐  │
│  │ State Management     │  │
│  │  (Provider Pattern)  │  │
│  └──────────────────────┘  │
│          ▲                 │
│          │                 │
│  ┌──────────────────────┐  │
│  │ Business Logic       │  │
│  │  (Services)          │  │
│  └──────────────────────┘  │
└────────────────────────────┘
           ▲
           │ HTTP/REST
           │
┌────────────────────────────────────────┐
│      Python Backend (Flask)            │
│                                        │
│  ┌──────────────────────────────────┐ │
│  │    API Routes & Controllers      │ │
│  └──────────────────────────────────┘ │
│              ▲                        │
│              │                        │
│  ┌──────────────────────────────────┐ │
│  │   Business Logic & Services      │ │
│  │  - Mood Detection                │ │
│  │  - Fabric Identification         │ │
│  │  - Recommendations Engine        │ │
│  └──────────────────────────────────┘ │
│              ▲                        │
│              │                        │
│  ┌──────────────────────────────────┐ │
│  │   Data Access Layer              │ │
│  │  (SQLAlchemy ORM)                │ │
│  └──────────────────────────────────┘ │
│              ▲                        │
│              │                        │
└────────────────────────────────────────┘
           ▲
           │
    ┌──────┴─────────┬──────────────┐
    │                │              │
┌───────────┐   ┌─────────┐   ┌──────────┐
│PostgreSQL │   │Firebase │   │Cloud     │
│Database   │   │Storage  │   │Vision    │
└───────────┘   └─────────┘   └──────────┘
```

## Data Flow Diagram

### User Registration Flow
```
User Registration Input
    ↓
Validation (Email, Password strength)
    ↓
API Call: POST /auth/register
    ↓
Backend: Hash Password, Create User
    ↓
Database: Store User Record
    ↓
Generate JWT Token
    ↓
Return Token + User Data
    ↓
Store Token in SharedPreferences
    ↓
Navigation to Dashboard
```

### Mood Detection Flow
```
User Captures Selfie
    ↓
Image Validation (Size, Format)
    ↓
API Call: POST /mood/detect (Multipart)
    ↓
Backend: Receive Image
    ↓
AI Model: Detect Emotion
    ↓
Generate Confidence Scores
    ↓
Store in Database
    ↓
Return Detected Mood
    ↓
UI: Display Mood & Confidence
    ↓
Trigger Recommendation Generation
```

### Recommendation Flow
```
User Mood Detected
    ↓
Fetch User's Wardrobe
    ↓
Filter by Mood + Fabrics
    ↓
Score Outfits
    ↓
Recommendation Engine:
  - Calculate compatibility
  - Apply fashion rules
  - Sort by score
    ↓
Return Top 5 Recommendations
    ↓
Display with Details
    ↓
User Can Mark as Favorite
```

## Authentication Sequence Diagram

```
Frontend              Backend              Database
   │                    │                     │
   │  Register Request  │                     │
   ├───────────────────>│                     │
   │                    │                     │
   │                    │  Validate Input     │
   │                    │                     │
   │                    │  Hash Password      │
   │                    │                     │
   │                    │  Create User Record │
   │                    ├────────────────────>│
   │                    │<────────────────────┤
   │                    │   User Stored       │
   │                    │                     │
   │                    │ Generate JWT Token  │
   │                    │                     │
   │  JWT + User Data   │                     │
   │<───────────────────┤                     │
   │                    │                     │
   │  Store Token       │                     │
   │  (SharedPrefs)     │                     │
   │                    │                     │
   │ Add Token to       │                     │
   │ Future Requests    │                     │
```

## Module Dependencies

```
auth_provider
    └── auth_service
        └── api_service
            └── dio (HTTP client)

customer_home
    ├── recommendation_service
    │   └── api_service
    └── user_service
        └── api_service

mood_detection
    ├── image_service (Camera/Gallery)
    └── mood_service
        └── api_service

wardrobe
    └── clothing_service
        └── api_service

admin_dashboard
    └── admin_service
        └── api_service

staff_dashboard
    └── staff_service
        └── api_service
```

## Technology Stack Details

### Frontend (Flutter)

**Core Framework:**
- Flutter 3.10.7+
- Dart 3.0+

**State Management:**
- Provider ^6.2.0 - Reactive state management
- ChangeNotifier for local state

**Navigation:**
- GoRouter ^13.2.0 - Modern routing with deep linking
- Named routes for type-safe navigation

**Networking:**
- Dio ^5.4.0 - HTTP client with interceptors
- Http ^1.1.0 - Alternative HTTP client

**UI/Design:**
- Material 3 - Latest Material Design
- Google Fonts ^6.1.0 - Custom typography
- Flutter Animate ^4.5.0 - Smooth animations
- ScreenUtil ^5.9.0 - Responsive design

**Data Persistence:**
- SharedPreferences ^2.2.2 - Key-value storage
- Hive ^2.2.3 - Local database (optional)

**Camera & Images:**
- Camera ^0.11.0+1 - Native camera access
- ImagePicker ^1.1.0 - Gallery access
- Image ^4.1.0 - Image processing

**Authentication:**
- Firebase Auth ^4.19.0 - Auth backend
- JWT token handling

**Firebase:**
- Firebase Core ^2.28.0
- Cloud Firestore ^4.16.0
- Firebase Storage ^11.7.0

**Utilities:**
- Logger ^2.4.0 - Debug logging
- Uuid ^4.1.0 - ID generation
- Intl ^0.19.0 - Internationalization

### Backend (Python)

**Web Framework:**
- Flask 3.0.0 - Lightweight web framework
- Flask-CORS - Cross-origin resource sharing

**Database ORM:**
- SQLAlchemy 2.0.0 - SQL toolkit and ORM
- Flask-SQLAlchemy 3.1.1 - Flask integration

**Authentication:**
- PyJWT 2.8.1 - JSON Web Tokens
- Bcrypt 4.1.2 - Password hashing

**API Client:**
- Requests 2.31.0 - HTTP library
- Dio alternative in Python

**Image Processing:**
- Pillow 10.1.0 - Image manipulation
- OpenCV 4.8.1.78 - Computer vision
- Scikit-Image 0.22.0 - Image processing

**Machine Learning (Optional):**
- NumPy 1.24.0 - Numerical computing
- Scikit-learn 1.3.0 - ML algorithms
- TensorFlow 2.14.0 - Deep learning
- Transformers 4.35.2 - NLP models

**Cloud Services:**
- Firebase Admin SDK 6.4.0 - Firebase integration

**Deployment:**
- Gunicorn 21.2.0 - WSGI HTTP Server
- Python-dotenv 1.0.0 - Environment variables

**Development:**
- Pytest 7.4.3 - Testing framework
- Black 23.12.1 - Code formatter
- Flake8 6.1.0 - Code linter

---

## Security Architecture

### Authentication Flow
```
1. User credentials hashed with bcrypt
2. Backend generates JWT token
3. Token stored in secure local storage
4. Token sent with each request
5. Token validated on backend
6. Automatic token refresh on expiry
```

### Data Protection
```
- Passwords: bcrypt hashing with salt
- Tokens: JWT with HS256 signature
- API: HTTPS/TLS encryption
- Database: PostgreSQL encryption
- Files: Firebase Storage with ACLs
```

### Role-Based Access Control (RBAC)
```
Admin
 ├── User Management
 ├── System Statistics
 ├── Fashion Rules
 └── Fabric Categories

Staff
 ├── Trend Management
 ├── Outfit Management
 ├── Fabric Classification
 └── Feedback Review

Customer
 ├── Mood Detection
 ├── Wardrobe Management
 ├── View Recommendations
 └── History
```

---

## Scalability Considerations

### Horizontal Scaling
- Stateless backend design (no server-side sessions)
- Load balancing with Nginx/HAProxy
- Database replication and sharding

### Vertical Scaling
- Async task processing with Celery
- Caching layer (Redis)
- CDN for static assets

### Performance Optimization
- Image compression and lazy loading
- Database query optimization
- API response caching
- Local state persistence

---

## Deployment Topology

```
User Devices (iOS/Android/Web)
           ↓
   [CDN - Cloudflare]
           ↓
   [Load Balancer]
      ↙  ↓  ↘
[API 1][API 2][API 3]  (Multiple instances)
      ↘  ↓  ↙
   [Database Master]
           ↓
   [Database Replicas]
           
[Firebase]  ← Auth, Storage
[Redis]    ← Caching
[S3]       ← Image Storage
```

---

## Future Architecture Enhancements

1. **Microservices**: Separate services for auth, recommendations, mood
2. **Event-Driven**: Kafka for real-time updates
3. **GraphQL**: Alternative to REST API
4. **Machine Learning Pipeline**: ML model training and deployment
5. **Real-time Features**: WebSockets for live updates
6. **Advanced Caching**: Distributed caching with Redis Cluster

---

*Architecture Overview - Last Updated: January 16, 2026*
