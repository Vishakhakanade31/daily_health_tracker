# 📱 Daily Health Tracker

A Flutter application built using **GetX** and **MVC architecture** that demonstrates Google Authentication, REST API integration, Lazy Loading, Graph visualization, Countdown Timer, and simple UI animations.

---

## 🚀 Features

- ✅ Google Sign-In Authentication
- ✅ MVC Architecture (Models, Views, Controllers)
- ✅ GetX (State Management, Routing, Dependency Injection)
- ✅ REST API Integration (JSONPlaceholder)
- ✅ Infinite Scroll / Lazy Loading
- ✅ 7-Day Health Steps Graph (fl_chart)
- ✅ Countdown Timer (Next Activity Reminder)
- ✅ Dark Mode Toggle
- ✅ Simple UI Animations

---

## 🏗 Architecture Used

This project follows **MVC Architecture**:

```
lib/
├── models/
├── views/
├── controllers/
├── services/
├── routes/
├── widgets/
├── utils/
└── main.dart
```

- **Models** → Data structures
- **Views** → UI Screens
- **Controllers** → Business Logic using GetX
- **Services** → API Calls
- **Routes** → Navigation management

---

## 📦 Packages Used

- get
- google_sign_in
- http
- fl_chart
- firebase_core
- firebase_auth

---

## 🔐 Google Authentication Setup

To enable Google Login:

1. Go to Firebase Console
2. Create a new project
3. Enable Google Sign-In in Authentication section
4. Add Android app in Firebase
5. Download `google-services.json`
6. Place it inside:

```
android/app/
```

7. Add SHA-1 key:

```
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

8. Run the project:

```
flutter clean
flutter pub get
flutter run
```

---

## 🌐 API Used

Mock API for Activity Logs:

```
https://jsonplaceholder.typicode.com/posts
```

Pagination implemented using:
- `_start`
- `_limit`

---

## 📊 Screens

- 🔐 Login Screen (Google Sign-In)
- 🏠 Dashboard (Profile + Timer)
- 📜 Activity Logs (Lazy Loading)
- 📈 Weekly Steps Graph

(Add screenshots here if available)

Example:

```
![Login Screen](screenshots/login.png)
![Dashboard](screenshots/dashboard.png)
![Graph](screenshots/graph.png)
```

---

## ⏳ Countdown Timer Feature

- 10-minute timer
- Auto countdown
- Manual reset option
- Built using `Timer.periodic`

---

## 🎨 Animations Included

- Fade-in animation on dashboard elements
- Button scale animation
- Smooth navigation using GetX

---

## 🌙 Dark Mode

Dark mode toggle available in Dashboard using:

```dart
Get.changeTheme()
```

---

## ▶️ How to Run Project

```
git clone <your-repo-link>
cd daily_health_tracker
flutter pub get
flutter run
```

---

## 🎯 Assignment Requirements Covered

| Feature | Status |
|----------|--------|
| Google Login | ✅ |
| MVC + GetX | ✅ |
| REST API | ✅ |
| Lazy Loading | ✅ |
| Graph | ✅ |
| Timer | ✅ |
| Animations | ✅ |
| Clean Code | ✅ |
| Dark Mode | ✅ |

---

## 📌 Future Improvements

- Local Notifications
- Real health API integration
- Persistent Login
- Unit Testing

---

## 👩‍💻 Developed By

Vishakha Kanade
Flutter Developer

---
