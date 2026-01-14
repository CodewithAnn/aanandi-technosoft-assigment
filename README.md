# 📱 Aanandi News App  
### Assignment Submission – API Integration, CRUD & Authentication

---

## 👤 Developer Details

- **Name:** Anand Jha  
- **Role:** Flutter Developer  
- **Assignment Type:** Mobile Application Development  
- **Platform:** Android (APK Provided)

---

## 📌 Project Overview

**News Manager App** is a Flutter-based mobile application developed to fulfill the following three assignment tasks:

1. **API Integration**
2. **CRUD Application**
3. **Authentication Module (JWT-based)**

The application follows **clean architecture**, uses **Cubit (Bloc)** for state management, and integrates **Supabase JWT Authentication** along with a **public News API**.

---

## ✅ Task 1: API Integration

### 🔗 API Used
- **Public News API:** GNews API  




### ⚙️ Implementation Details
- Networking handled using **Dio + Retrofit**
- Response parsing using **JSON Serialization**
- Clean separation of:
- Data layer
- State management
- UI layer

### 🎨 UI Features
- Clean list-based UI
- News cards displaying:
- Image
- Title
- Description

### ❗ Error Handling
- No Internet connection
- API failure handling
- Timeout handling
- Empty state UI
- Retry button on failure

✔ **Task 1 completed successfully**

---


## ✅ Task 3: Authentication Module (JWT-based)

### 🔐 Authentication Method
- **Supabase Authentication (JWT-based)**

### 🔑 Features
- User Registration
- User Login
- Logout
- Auto-login using stored session
- Secure password encryption (handled internally by Supabase using bcrypt)

### 🧠 JWT Flow
- JWT token is automatically generated on login
- Token stored securely in the session
- Protected routes accessible only after authentication

### 🧾 Validation
- Email validation
- Password validation
- Proper error messages for invalid credentials

✔ **Task 3 completed successfully**

---

## 🧱 Tech Stack

| Layer | Technology |
|------|-----------|
| Frontend | Flutter |
| State Management | Cubit (Bloc) |
| Networking | Dio + Retrofit |
| Authentication | Supabase (JWT) |
| API | GNews API |
| Architecture | Clean Architecture |
| Platform | Android |

---


---


## 📦 APK Downloads

You can download the APK files from the links below:

- [⬇️ ARM64 APK](apks/app-arm64-v8a-release.apk)
- [⬇️ ARMv7 APK](apks/app-armeabi-v7a-release.apk)
- [⬇️ x86_64 APK](apks/app-x86_64-release.apk)
