# Sample Python Backend Structure

This directory contains the sample structure for a Python backend using Flask/FastAPI.

## Project Structure

```
backend/
├── config.py              # Configuration settings
├── requirements.txt       # Python dependencies
├── wsgi.py               # WSGI entry point
├── app.py                # Flask/FastAPI app initialization
├── models/               # Database models
│   ├── __init__.py
│   ├── user.py
│   ├── clothing_item.py
│   ├── mood_detection.py
│   ├── outfit_recommendation.py
│   └── fabric_category.py
├── routes/               # API endpoints
│   ├── __init__.py
│   ├── auth.py           # Authentication routes
│   ├── users.py          # User routes
│   ├── mood.py           # Mood detection routes
│   ├── clothing.py       # Clothing item routes
│   ├── recommendations.py # Recommendation routes
│   └── admin.py          # Admin routes
├── services/             # Business logic
│   ├── __init__.py
│   ├── auth_service.py
│   ├── mood_detection_service.py  # AI integration placeholder
│   ├── fabric_identification_service.py  # AI integration placeholder
│   ├── recommendation_engine.py
│   └── image_processing_service.py
├── middleware/           # Custom middleware
│   ├── __init__.py
│   ├── auth_middleware.py
│   ├── error_handler.py
│   └── logger.py
├── utils/                # Utility functions
│   ├── __init__.py
│   ├── validators.py
│   ├── decorators.py
│   └── constants.py
├── tests/                # Unit tests
│   ├── __init__.py
│   ├── test_auth.py
│   ├── test_users.py
│   └── test_recommendations.py
└── migrations/           # Database migrations
    └── env.py
```

## Key Dependencies

```
Flask==3.0.0
SQLAlchemy==2.0.0
Flask-SQLAlchemy==3.1.1
python-dotenv==1.0.0
PyJWT==2.8.1
bcrypt==4.1.2
Pillow==10.1.0
requests==2.31.0
numpy==1.24.0
scikit-learn==1.3.0
firebase-admin==6.4.0
flask-cors==4.0.0
```

## Environment Variables

```
.env
FLASK_ENV=development
FLASK_DEBUG=True
SECRET_KEY=your-secret-key-here
DATABASE_URL=postgresql://user:password@localhost/stylflo
FIREBASE_CONFIG=path/to/firebase/config.json
JWT_EXPIRY=86400
MAX_CONTENT_LENGTH=5242880
```

## Running the Backend

```bash
# Install dependencies
pip install -r requirements.txt

# Run migrations
flask db upgrade

# Start development server
flask run --port=5000

# Or using Gunicorn for production
gunicorn -w 4 -b 0.0.0.0:5000 wsgi:app
```

## Sample Implementation Files

See the individual files in this directory for sample implementations:
- `sample_app.py` - Flask app setup
- `sample_models.py` - SQLAlchemy models
- `sample_auth_routes.py` - Authentication endpoints
- `sample_ai_service.py` - Mood/Fabric detection service structure

## Database Models

### User Model
```python
class User(db.Model):
    id = db.Column(String(36), primary_key=True)
    email = db.Column(String(120), unique=True, nullable=False)
    password_hash = db.Column(String(255), nullable=False)
    full_name = db.Column(String(120), nullable=False)
    username = db.Column(String(50), unique=True, nullable=False)
    role = db.Column(String(20), default='customer')
    profile_image_url = db.Column(String(255))
    bio = db.Column(Text)
    is_active = db.Column(Boolean, default=True)
    created_at = db.Column(DateTime, default=datetime.utcnow)
    updated_at = db.Column(DateTime, onupdate=datetime.utcnow)
```

### Mood Detection Model
```python
class MoodDetection(db.Model):
    id = db.Column(String(36), primary_key=True)
    user_id = db.Column(String(36), ForeignKey('user.id'), nullable=False)
    selfie_image_url = db.Column(String(255))
    detected_mood = db.Column(String(50), nullable=False)
    mood_confidence = db.Column(JSON)  # Dict of mood probabilities
    timestamp = db.Column(DateTime, default=datetime.utcnow)
    additional_notes = db.Column(Text)
```

### Clothing Item Model
```python
class ClothingItem(db.Model):
    id = db.Column(String(36), primary_key=True)
    user_id = db.Column(String(36), ForeignKey('user.id'), nullable=False)
    name = db.Column(String(120), nullable=False)
    category = db.Column(String(50))  # Top, Bottom, Dress, etc.
    fabric_type = db.Column(String(50))
    color = db.Column(String(50))
    image_url = db.Column(String(255))
    comfort_level = db.Column(String(50))
    tags = db.Column(JSON)
    is_favorite = db.Column(Boolean, default=False)
    date_added = db.Column(DateTime, default=datetime.utcnow)
```

### Outfit Recommendation Model
```python
class OutfitRecommendation(db.Model):
    id = db.Column(String(36), primary_key=True)
    user_id = db.Column(String(36), ForeignKey('user.id'), nullable=False)
    title = db.Column(String(120), nullable=False)
    description = db.Column(Text)
    mood_type = db.Column(String(50))
    clothing_items = db.Column(JSON)  # List of item IDs
    dominant_fabrics = db.Column(JSON)  # List of fabric types
    image_url = db.Column(String(255))
    confidence_score = db.Column(Float)  # 0-1
    view_count = db.Column(Integer, default=0)
    is_favorite = db.Column(Boolean, default=False)
    created_at = db.Column(DateTime, default=datetime.utcnow)
```

## AI Service Placeholders

The backend should include placeholder AI services that can be integrated with actual ML models:

### Mood Detection Service
```python
class MoodDetectionService:
    def detect_mood(self, image_path):
        # TODO: Integrate with emotion detection model
        # For now, return mock data
        return {
            'detected_mood': 'Happy',
            'confidence': {
                'Happy': 0.85,
                'Calm': 0.10,
                'Excited': 0.05
            }
        }
```

### Fabric Identification Service
```python
class FabricIdentificationService:
    def identify_fabric(self, image_path):
        # TODO: Integrate with fabric classification model
        # For now, return mock data
        return {
            'fabric_type': 'Cotton',
            'confidence': 0.92,
            'properties': {
                'weight': 'light',
                'texture': 'smooth'
            }
        }
```

### Recommendation Engine
```python
class RecommendationEngine:
    def get_recommendations(self, user_id, mood=None, limit=5):
        # Combine mood, user's wardrobe, and fashion trends
        # Return personalized recommendations
        pass
    
    def calculate_outfit_score(self, clothing_items, mood):
        # Score outfit based on mood, fabrics, colors, etc.
        pass
```

## Testing

```bash
# Run tests
pytest

# With coverage
pytest --cov=app tests/

# Specific test file
pytest tests/test_auth.py -v
```

## Security Considerations

1. Use environment variables for sensitive data
2. Implement rate limiting on API endpoints
3. Validate all user inputs
4. Use HTTPS in production
5. Implement CORS carefully
6. Hash passwords using bcrypt
7. Validate JWT tokens properly
8. Implement role-based access control
9. Log important events
10. Regular security audits

## Deployment

See `DEPLOYMENT.md` for deployment instructions to cloud platforms like:
- Heroku
- AWS
- Google Cloud Platform
- DigitalOcean
- Railway.app
