Firebase Setup Guide for Hotel Management System

This guide explains how to set up Firebase for the Hotel Management System built with Flutter. Follow these steps before running the app.

1. Create a Firebase Project

Visit the Firebase Console:
https://console.firebase.google.com

Click "Add project"

Enter a project name (e.g., hotel-management-system)

Continue through the setup wizard

Google Analytics can be disabled for this project

Click Create project and wait for it to finish

When done, click Continue

2. Add Your Android App

In Firebase, click the Android icon to register an app

Fill in the details:

Package name:
com.school.hotelmanagement.hotel_management_flutter

App nickname is optional

Debug signing certificate can be left empty

Click Register app

3. Add google-services.json

Download the google-services.json file provided by Firebase

Move it into the project here:

android/app/google-services.json


Continue through the steps in Firebase until the setup is complete

4. Enable Email/Password Authentication

Open the Authentication section

Click Get started

Go to Sign-in method

Enable Email/Password

Save the changes

(No need to enable Email Link sign-in.)

5. Create the Firestore Database

Open Firestore Database from the left menu

Click Create database

Choose Start in test mode (good for development)

Select a region closest to you

Click Enable

You should now have an empty Firestore database ready to be used.

6. Apply Firestore Security Rules

Replace the default rules with the following:

rules_version = '2';
service cloud.firestore {
match /databases/{database}/documents {
match /hotels/{hotelId} {
allow read: if request.auth != null;
allow create: if request.auth != null;
allow update, delete: if request.auth != null;
}
}
}


Then click Publish.

7. Confirm Your Setup

Make sure the files look like this:

hotel_management_flutter/
├── android/
│   ├── app/
│   │   ├── google-services.json   ← MUST be here
│   │   └── build.gradle
│   └── build.gradle


Your google-services.json should contain your project ID and the package name you registered.

8. Run the Application

In your terminal:

flutter pub get
flutter clean
flutter run


If all Firebase steps were followed correctly, the app should launch without errors.

Testing Your Setup
Authentication Test

Open the app

Create a new account (e.g., test@example.com / test123)

After signing up, you should reach the home screen

Firestore Test

Add a new hotel from the app

Go to the Firestore console

You should see a new hotels collection and a document created

Verify Data

Firebase → Authentication → Users → Should list your test user

Firebase → Firestore → Data → Should show hotel entries

Troubleshooting
Problem: “Firebase not initialized”

File missing? Check: android/app/google-services.json

After adding the file, run:

flutter clean
flutter pub get

“PERMISSION_DENIED” Errors

Check if you updated Firestore rules

Ensure the user is logged in

google-services.json Not Found

Download again from Firebase

Ensure the filename is correct

Place it in the right folder

Authentication Not Working

Confirm Email/Password login is enabled

Check network connection

Look at the debug console for the exact error

Build Fails

Try:

cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
