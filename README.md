# mset_application_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


Folder Structure

Main Folder lib

SubFolders

Models -> Consists of models for the teh project
Resources -> Consists of resources like colors, fonts, strings and styles used in the project
Screens -> Consist of the various UI used in the project
Services -> Consists of API call, token generation and talkback services
Utils - Consists of utility files like validations and shared preferences
Widgets - Consist of Refactored widgets used again and again across the project

Token Handling

There is a fake token generated at the time of login which is stored in Shared Preferences. 
This token helps in the auth functionality as once user log in the app he will remain signed in till then he doesn't logout by himself

Bonus Features

Enabling of Talkback
Shimmer Effect & Animation
Proper error handling and messages shown to user
Responsive Layout
Log in / Logout Functionality
Across user availability

Limitations

Only works for Public Repo not for Private
Shows results only for Open repo




