#!/usr/bin/env python3
"""
Sample Flask Application Setup for STYLFLO Backend

This is a simplified example showing the basic structure
of the backend application using Flask.
"""

from flask import Flask, jsonify
from flask_cors import CORS
from flask_sqlalchemy import SQLAlchemy
from datetime import datetime, timedelta
import jwt
import os
from dotenv import load_dotenv

load_dotenv()

# Initialize Flask App
app = Flask(__name__)
CORS(app)

# Configuration
app.config['SQLALCHEMY_DATABASE_URI'] = os.getenv('DATABASE_URL', 'sqlite:///stylflo.db')
app.config['SECRET_KEY'] = os.getenv('SECRET_KEY', 'dev-secret-key')
app.config['JWT_EXPIRY'] = int(os.getenv('JWT_EXPIRY', 86400))
app.config['MAX_CONTENT_LENGTH'] = 5 * 1024 * 1024  # 5MB

# Initialize Database
db = SQLAlchemy(app)

# ============ Sample Decorators ============

def token_required(f):
    """Decorator to check JWT token"""
    from functools import wraps
    from flask import request
    
    @wraps(f)
    def decorated(*args, **kwargs):
        token = None
        
        if 'Authorization' in request.headers:
            auth_header = request.headers['Authorization']
            try:
                token = auth_header.split(" ")[1]
            except IndexError:
                return jsonify({'success': False, 'message': 'Invalid token format'}), 401
        
        if not token:
            return jsonify({'success': False, 'message': 'Token is missing'}), 401
        
        try:
            data = jwt.decode(token, app.config['SECRET_KEY'], algorithms=['HS256'])
            current_user_id = data['user_id']
        except jwt.ExpiredSignatureError:
            return jsonify({'success': False, 'message': 'Token has expired'}), 401
        except jwt.InvalidTokenError:
            return jsonify({'success': False, 'message': 'Invalid token'}), 401
        
        return f(current_user_id, *args, **kwargs)
    
    return decorated

def admin_required(f):
    """Decorator to check admin role"""
    from functools import wraps
    from flask import request
    
    @wraps(f)
    @token_required
    def decorated(current_user_id, *args, **kwargs):
        # TODO: Check if user has admin role
        # user = User.query.get(current_user_id)
        # if user.role != 'admin':
        #     return jsonify({'success': False, 'message': 'Admin access required'}), 403
        return f(current_user_id, *args, **kwargs)
    
    return decorated

# ============ Sample Models ============

class User(db.Model):
    """User model for authentication"""
    id = db.Column(db.String(36), primary_key=True)
    email = db.Column(db.String(120), unique=True, nullable=False)
    password_hash = db.Column(db.String(255), nullable=False)
    full_name = db.Column(db.String(120), nullable=False)
    username = db.Column(db.String(50), unique=True, nullable=False)
    role = db.Column(db.String(20), default='customer')
    profile_image_url = db.Column(db.String(255))
    bio = db.Column(db.Text)
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, onupdate=datetime.utcnow)
    
    def to_dict(self):
        return {
            'id': self.id,
            'email': self.email,
            'full_name': self.full_name,
            'username': self.username,
            'role': self.role,
            'profile_image_url': self.profile_image_url,
            'bio': self.bio,
            'is_active': self.is_active,
            'created_at': self.created_at.isoformat() if self.created_at else None,
        }

# ============ Sample Routes ============

@app.route('/api/v1/health', methods=['GET'])
def health_check():
    """Health check endpoint"""
    return jsonify({
        'success': True,
        'message': 'API is running',
        'timestamp': datetime.utcnow().isoformat()
    })

@app.route('/api/v1/auth/register', methods=['POST'])
def register():
    """Register new user endpoint"""
    from flask import request
    import uuid
    import bcrypt
    
    try:
        data = request.get_json()
        
        # Validation
        required_fields = ['email', 'password', 'full_name', 'username']
        for field in required_fields:
            if field not in data or not data[field]:
                return jsonify({
                    'success': False,
                    'message': f'{field} is required'
                }), 400
        
        # Check if user exists
        if User.query.filter_by(email=data['email']).first():
            return jsonify({
                'success': False,
                'message': 'Email already registered'
            }), 400
        
        # Create user
        user_id = str(uuid.uuid4())
        password_hash = bcrypt.hashpw(data['password'].encode('utf-8'), bcrypt.gensalt())
        
        user = User(
            id=user_id,
            email=data['email'],
            password_hash=password_hash,
            full_name=data['full_name'],
            username=data['username'],
            role=data.get('role', 'customer')
        )
        
        db.session.add(user)
        db.session.commit()
        
        # Generate token
        token = jwt.encode({
            'user_id': user_id,
            'email': data['email'],
            'exp': datetime.utcnow() + timedelta(seconds=app.config['JWT_EXPIRY'])
        }, app.config['SECRET_KEY'], algorithm='HS256')
        
        return jsonify({
            'success': True,
            'message': 'User registered successfully',
            'token': token,
            'user': user.to_dict()
        }), 201
    
    except Exception as e:
        db.session.rollback()
        return jsonify({
            'success': False,
            'message': str(e)
        }), 500

@app.route('/api/v1/auth/login', methods=['POST'])
def login():
    """Login endpoint"""
    from flask import request
    import bcrypt
    
    try:
        data = request.get_json()
        
        if not data.get('email') or not data.get('password'):
            return jsonify({
                'success': False,
                'message': 'Email and password required'
            }), 400
        
        user = User.query.filter_by(email=data['email']).first()
        
        if not user:
            return jsonify({
                'success': False,
                'message': 'Invalid credentials'
            }), 401
        
        # Verify password
        if not bcrypt.checkpw(data['password'].encode('utf-8'), user.password_hash):
            return jsonify({
                'success': False,
                'message': 'Invalid credentials'
            }), 401
        
        # Generate token
        token = jwt.encode({
            'user_id': user.id,
            'email': user.email,
            'exp': datetime.utcnow() + timedelta(seconds=app.config['JWT_EXPIRY'])
        }, app.config['SECRET_KEY'], algorithm='HS256')
        
        return jsonify({
            'success': True,
            'message': 'Login successful',
            'token': token,
            'user': user.to_dict()
        }), 200
    
    except Exception as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 500

@app.route('/api/v1/auth/verify-token', methods=['POST'])
@token_required
def verify_token(current_user_id):
    """Verify JWT token"""
    return jsonify({
        'success': True,
        'message': 'Token is valid'
    }), 200

@app.route('/api/v1/users/profile', methods=['GET'])
@token_required
def get_profile(current_user_id):
    """Get user profile"""
    user = User.query.get(current_user_id)
    
    if not user:
        return jsonify({
            'success': False,
            'message': 'User not found'
        }), 404
    
    return jsonify({
        'success': True,
        'user': user.to_dict()
    }), 200

@app.route('/api/v1/mood/detect', methods=['POST'])
@token_required
def detect_mood(current_user_id):
    """Detect mood from selfie (placeholder)"""
    from flask import request
    
    # Check if file is present
    if 'selfie' not in request.files:
        return jsonify({
            'success': False,
            'message': 'Selfie image is required'
        }), 400
    
    # TODO: Process image and detect mood using AI model
    # For now, return mock data
    
    import uuid
    mood_detection = {
        'id': str(uuid.uuid4()),
        'user_id': current_user_id,
        'detected_mood': 'Happy',
        'mood_confidence': {
            'Happy': 0.85,
            'Calm': 0.10,
            'Excited': 0.05
        },
        'selfie_image_url': 'https://example.com/selfies/...',
        'timestamp': datetime.utcnow().isoformat()
    }
    
    return jsonify({
        'success': True,
        'mood_detection': mood_detection
    }), 200

@app.route('/api/v1/admin/stats', methods=['GET'])
@token_required
def get_system_stats(current_user_id):
    """Get system statistics (admin only)"""
    # TODO: Check if user is admin
    
    stats = {
        'total_users': 1234,
        'active_customers': 890,
        'active_staff': 25,
        'active_admins': 5,
        'total_recommendations': 12450,
        'avg_recommendation_confidence': 0.87,
        'system_uptime': '99.8%',
        'api_requests_today': 45678
    }
    
    return jsonify({
        'success': True,
        'stats': stats
    }), 200

# ============ Error Handlers ============

@app.errorhandler(404)
def not_found(error):
    """Handle 404 errors"""
    return jsonify({
        'success': False,
        'message': 'Endpoint not found',
        'status_code': 404
    }), 404

@app.errorhandler(500)
def server_error(error):
    """Handle 500 errors"""
    return jsonify({
        'success': False,
        'message': 'Internal server error',
        'status_code': 500
    }), 500

# ============ Database Initialization ============

@app.shell_context_processor
def make_shell_context():
    """Register shell context"""
    return {'db': db, 'User': User}

if __name__ == '__main__':
    with app.app_context():
        db.create_all()
    app.run(debug=True, port=5000)
