This is a Flutter-based mobile application designed for managing hotel information.
It includes user authentication, complete CRUD operations for hotels, and real-time data updates using Firebase Firestore.
The project was created for academic purposes to demonstrate Firebase integration, state management, and mobile UI development.

Features
==== Authentication

Email/password registration and login

Input validation for all fields

Forgot password with email reset

Firebase Authentication for secure login

Automatic session handling

==== Hotel Management

Add detailed hotel information

View all hotels in a searchable list

Open a full detail page for each hotel

Edit existing hotel data

Delete hotels with confirmation prompts

Search by hotel name, city, or country

==== Hotel Information

Each hotel entry contains:

Hotel name

Full address (address, city, country)

Description

Number of rooms

Price per night

Rating slider (0 to 5 stars)

Amenities (WiFi, Parking, Pool, Gym, etc.)

Phone number & email

Created date

Linked user ID

Technical Stack

Flutter 3.0+

Dart Language

Provider for state management

Firebase Authentication

Cloud Firestore (NoSQL database)

Firebase Setup
1. Create Firebase Project

Go to https://console.firebase.google.com

Create or select a project

Follow the setup steps

2. Add Android App

Register app with package name:
com.school.hotelmanagement.hotel_management_flutter

Download google-services.json

Place it in:
android/app/google-services.json

3. Enable Email/Password Login

Firebase Console → Authentication → Sign-in Method → Enable Email/Password

4. Create Firestore Database

Firebase Console → Firestore Database

Create database (test mode recommended during development)

5. Recommended Security Rules
   rules_version = '2';
   service cloud.firestore {
   match /databases/{database}/documents {
   match /hotels/{hotelId} {
   allow read, write: if request.auth != null;
   }
   }
   }

Running the Project
Requirements

Flutter SDK installed

Android Studio or VS Code

Android emulator or real device

Firebase project setup

Commands
flutter pub get
flutter run

Project Structure
lib/
├── main.dart
├── models/
│   └── hotel_model.dart
├── providers/
│   ├── auth_provider.dart
│   └── hotel_provider.dart
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── register_screen.dart
│   │   └── forgot_password_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   └── hotels/
│       ├── add_hotel_screen.dart
│       ├── edit_hotel_screen.dart
│       └── hotel_detail_screen.dart
├── widgets/
│   ├── custom_text_field.dart
│   └── hotel_card.dart
└── utils/
└── validators.dart

Key Implementation Details
✔ Form Validation

Email formatting

Password minimum length

Required fields

Number/price validation

Phone number formatting

✔ State Management (Provider)

Separate providers for auth and hotel data

Real-time updates with notifyListeners()

Clean separation of UI and logic

✔ UI/UX

Material Design 3

Responsive layout

Loading indicators

Snackbars for messages

Floating action button for adding new hotels

How to Test

Register a new account

Login

Add a hotel

Search hotels

Open a hotel’s detail screen

Edit hotel details

Delete a hotel

Logout

Everything updates in real-time due to Firestore streams.

Troubleshooting
“Firebase not initialized”

Confirm google-services.json is correctly placed

Run flutter clean then flutter pub get

Authentication issues

Check if Email/Password sign-in is enabled

Firestore "permission denied"

User must be logged in

Update Firestore security rules

Future Improvements

Hotel image upload

Reservation/booking system

Role-based access (admin/staff)

Push notifications

Multi-language support

More detailed amenities