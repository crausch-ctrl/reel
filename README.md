Reel

A Flutter app where you sign in with Firebase, search movies from TMDB, and open a detail page for any movie.

Platform: Android (tested on a Pixel 8 emulator, Android 17 / API 37)

How to run
What you need
Flutter (built with 3.50.1, Dart 3.14)
Android Studio with the Android SDK and an emulator
A TMDB account with an API Read Access Token
A Firebase project (steps below)
1. Firebase setup
Create a project in the Firebase console.
Add an Android app with the package name com.example.reel.
Add your debug SHA-1 fingerprint (needed for Google sign-in). Get it with:
cd android
./gradlew signingReport

Copy the SHA1 line under Variant: debug. 4. Go to Authentication → Sign-in method and enable Email/Password and Google. 5. Go to Authentication → Settings → User actions and turn off Email enumeration protection. (See "Decisions" below for why.) 6. Download google-services.json and put it in android/app/. This file is in .gitignore, so it is not in the repo. You need your own.

2. TMDB token

The token is not in the code. You pass it in when you run the app with --dart-define:

flutter pub get
flutter run --dart-define=TMDB_TOKEN=your_read_access_token

The app reads it with String.fromEnvironment('TMDB_TOKEN') in lib/providers/movie_providers.dart.

3. Tests
flutter test
test/models/: Movie.fromJson and MovieDetail.fromJson with a null poster, an empty release date, and a null runtime
test/services/: MovieService search with a mocked http.Client, for a success and a 401
test/screens/: a widget test for the Search screen showing the error state with a Retry button
Project structure
lib/
  models/      Movie, MovieDetail, MoviePage (plain classes with fromJson)
  services/    AuthService (wraps FirebaseAuth), MovieService (wraps http)
  providers/   Riverpod providers, the search controller, and the router
  widgets/     MovieTile, ErrorView, EmptyView
  screens/     one file per screen
  main.dart

Widgets read providers, providers call services, and services take their dependencies (http.Client, FirebaseAuth) in the constructor so tests can pass fakes.

What I finished
Auth: sign up with a display name, sign in with email/password, sign in with Google, forgot password, sign out from Profile
Friendly error messages for wrong password, unknown email, weak password, and email already in use
go_router redirect: signed-in users go straight to Search, and signed-out users can only reach the auth screens
Search: trending movies before typing, 400 ms debounce, poster/title/year/rating with a placeholder for missing posters, paging when you scroll near the end (stops at total_pages), and loading / results / no results / error with Retry
Detail: backdrop, poster, title, tagline, year, runtime as 2h 28m, genres as chips, rating, and overview, with no crashes or "null" when TMDB data is missing
Profile: display name, email, sign-in method, and sign out
All required tests pass and flutter analyze shows no issues
What I didn't finish
No stretch goals
Only tested on Android
The sign-in, sign-up, and forgot-password screens share one auth controller, so an error from one screen can still show when you open another. It doesn't break anything, but I'd split them up with more time.
Decisions

1. Turned off email enumeration protection in Firebase. New Firebase projects have it on, and it makes a wrong password and an unknown email return the same error. The assignment wants a different message for each, so I turned it off. The tradeoff is that someone could check whether an email has an account, which is a small security cost.

2. Read vote_average as num, then convert to double. TMDB usually sends ratings like 8.4, but movies with no votes come back as 0, which is an int. Casting that straight to double crashes on Android. Using (json['vote_average'] as num).toDouble() handles both. I hit this with an unreleased movie that had a 0.0 rating.

3. Used userChanges() instead of authStateChanges(). At first the display name didn't show after sign up. authStateChanges() only fires on sign in and sign out, and the name gets set right after the account is created. userChanges() also fires on profile updates, so the name shows up right away.