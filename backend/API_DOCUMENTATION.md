# STYLFLO Backend API Documentation

## Overview
This document describes the REST API endpoints for the STYLFLO backend service. The backend is responsible for handling authentication, user management, mood detection, fabric identification, and outfit recommendations.

## Base URL
```
http://localhost:5000/api/v1
```

## Authentication
All protected endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <token>
```

---

## Auth Endpoints

### 1. Register User
**POST** `/auth/register`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123",
  "full_name": "John Doe",
  "username": "johndoe",
  "role": "customer"
}
```

**Response (200):**
```json
{
  "success": true,
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "full_name": "John Doe",
    "username": "johndoe",
    "role": "customer",
    "created_at": "2024-01-16T10:30:00Z"
  }
}
```

### 2. Login User
**POST** `/auth/login`

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

**Response (200):**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "full_name": "John Doe",
    "username": "johndoe",
    "role": "customer",
    "is_active": true
  }
}
```

### 3. Verify Token
**POST** `/auth/verify-token`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "message": "Token is valid"
}
```

### 4. Logout
**POST** `/auth/logout`
**Auth: Required**

---

## User Endpoints

### 1. Get User Profile
**GET** `/users/profile`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "user": {
    "id": "user_123",
    "email": "user@example.com",
    "full_name": "John Doe",
    "username": "johndoe",
    "profile_image_url": "https://...",
    "bio": "Fashion enthusiast",
    "role": "customer",
    "created_at": "2024-01-16T10:30:00Z"
  }
}
```

### 2. Update User Profile
**PUT** `/users/profile`
**Auth: Required**

**Request Body:**
```json
{
  "full_name": "Jane Doe",
  "bio": "Updated bio"
}
```

### 3. Upload Profile Image
**POST** `/users/profile/image`
**Auth: Required**
**Content-Type: multipart/form-data**

**Form Data:**
- `image`: (file) Profile image

---

## Mood Detection Endpoints

### 1. Detect Mood from Selfie
**POST** `/mood/detect`
**Auth: Required**
**Content-Type: multipart/form-data**

**Form Data:**
- `selfie`: (file) Selfie image

**Response (200):**
```json
{
  "success": true,
  "mood_detection": {
    "id": "mood_123",
    "user_id": "user_123",
    "detected_mood": "Happy",
    "mood_confidence": {
      "Happy": 0.85,
      "Calm": 0.10,
      "Excited": 0.05
    },
    "selfie_image_url": "https://...",
    "timestamp": "2024-01-16T14:30:00Z"
  }
}
```

### 2. Get Mood History
**GET** `/mood/history?limit=10&offset=0`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "moods": [
    {
      "id": "mood_123",
      "detected_mood": "Happy",
      "mood_confidence": {...},
      "timestamp": "2024-01-16T14:30:00Z"
    }
  ],
  "total": 25
}
```

---

## Clothing Item Endpoints

### 1. Add Clothing Item
**POST** `/clothing/add`
**Auth: Required**
**Content-Type: multipart/form-data**

**Form Data:**
- `image`: (file) Clothing item image
- `name`: (string) Item name
- `category`: (string) Category (Top, Bottom, Dress, etc.)
- `fabric_type`: (string) Fabric type
- `color`: (string) Color
- `comfort_level`: (string) Comfort level
- `tags`: (array) Tags

**Response (200):**
```json
{
  "success": true,
  "clothing_item": {
    "id": "item_123",
    "name": "Blue Shirt",
    "category": "Top",
    "fabric_type": "Cotton",
    "color": "Blue",
    "comfort_level": "Comfortable",
    "image_url": "https://...",
    "tags": ["casual", "summer"],
    "date_added": "2024-01-16T14:30:00Z"
  }
}
```

### 2. Get Wardrobe
**GET** `/clothing/wardrobe?category=Top&limit=20&offset=0`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "items": [
    {
      "id": "item_123",
      "name": "Blue Shirt",
      "category": "Top",
      "fabric_type": "Cotton",
      "color": "Blue",
      "image_url": "https://..."
    }
  ],
  "total": 45
}
```

### 3. Delete Clothing Item
**DELETE** `/clothing/{itemId}`
**Auth: Required**

---

## Recommendation Endpoints

### 1. Get Outfit Recommendations
**GET** `/recommendations?mood=Happy&limit=5&offset=0`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "recommendations": [
    {
      "id": "rec_123",
      "title": "Summer Casual",
      "description": "Perfect for a happy, relaxed day",
      "mood": "Happy",
      "clothing_items": ["item_1", "item_2", "item_3"],
      "dominant_fabrics": ["Cotton", "Linen"],
      "image_url": "https://...",
      "confidence_score": 0.92,
      "created_at": "2024-01-16T14:30:00Z",
      "is_favorite": false
    }
  ],
  "total": 12
}
```

### 2. Toggle Recommendation as Favorite
**POST** `/recommendations/{recommendationId}/favorite`
**Auth: Required**

**Response (200):**
```json
{
  "success": true,
  "is_favorite": true
}
```

### 3. Get Favorite Recommendations
**GET** `/recommendations/favorites?limit=10`
**Auth: Required**

---

## Admin Endpoints

### 1. Get All Users
**GET** `/admin/users?page=1&limit=20&role=customer&search=john`
**Auth: Required (Admin Only)**

**Response (200):**
```json
{
  "success": true,
  "users": [
    {
      "id": "user_123",
      "email": "user@example.com",
      "full_name": "John Doe",
      "username": "johndoe",
      "role": "customer",
      "created_at": "2024-01-16T10:30:00Z",
      "is_active": true
    }
  ],
  "total": 1234,
  "page": 1,
  "total_pages": 62
}
```

### 2. Get System Stats
**GET** `/admin/stats`
**Auth: Required (Admin Only)**

**Response (200):**
```json
{
  "success": true,
  "stats": {
    "total_users": 1234,
    "active_customers": 890,
    "active_staff": 25,
    "active_admins": 5,
    "total_recommendations": 12450,
    "avg_recommendation_confidence": 0.87,
    "system_uptime": "99.8%",
    "api_requests_today": 45678
  }
}
```

### 3. Deactivate User
**POST** `/admin/users/{userId}/deactivate`
**Auth: Required (Admin Only)**

### 4. Manage Fabric Categories
**GET** `/admin/fabric-categories`
**POST** `/admin/fabric-categories`
**PUT** `/admin/fabric-categories/{categoryId}`
**DELETE** `/admin/fabric-categories/{categoryId}`

### 5. Manage Fashion Rules
**GET** `/admin/fashion-rules`
**POST** `/admin/fashion-rules`
**PUT** `/admin/fashion-rules/{ruleId}`
**DELETE** `/admin/fashion-rules/{ruleId}`

---

## Error Responses

### 400 Bad Request
```json
{
  "success": false,
  "message": "Invalid input parameters",
  "errors": {
    "email": "Invalid email format"
  }
}
```

### 401 Unauthorized
```json
{
  "success": false,
  "message": "Authentication required",
  "status_code": 401
}
```

### 403 Forbidden
```json
{
  "success": false,
  "message": "You do not have permission to perform this action",
  "status_code": 403
}
```

### 404 Not Found
```json
{
  "success": false,
  "message": "Resource not found",
  "status_code": 404
}
```

### 500 Server Error
```json
{
  "success": false,
  "message": "Internal server error",
  "status_code": 500
}
```

---

## Implementation Notes

1. **Authentication**: Uses JWT tokens with 24-hour expiry
2. **Rate Limiting**: 100 requests per minute per user
3. **File Size**: Maximum 5MB for image uploads
4. **Pagination**: Default limit is 20, maximum 100
5. **Timestamps**: All timestamps are in ISO 8601 format (UTC)
6. **Image Processing**: Images are automatically resized to 1080x1080
7. **CORS**: Enabled for http://localhost:3000 and production domains

---

## Future Enhancements

1. WebSocket support for real-time notifications
2. Batch API operations
3. Webhook support for events
4. Advanced filtering and search
5. Export functionality (CSV, PDF)
6. Analytics endpoints
7. Machine learning model versioning
