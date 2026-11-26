# Student Study Planner

A beginner-friendly Flutter app with four pages: Home, Tasks, Profile, and
Progress. The app uses sample content and does not connect to a backend.

## Interactions

Tasks can be searched, added, marked complete, edited, and deleted. These
changes are kept in memory and reset when the app is closed. Home task links
open the Tasks page; other sample-data controls show a short message.

## Run the app

1. Open this folder in VS Code.
2. Start an Android/iOS emulator or connect a phone with USB debugging enabled.
3. Select the device from VS Code's device selector.
4. Open `lib/main.dart` and choose **Run > Start Debugging**, or run:

   ```sh
   flutter run
   ```

## Personalize your profile

Open `lib/screens/profile_page.dart` and replace the `studentDepartment` and
`studentSemester` placeholder values near the top of the file.
