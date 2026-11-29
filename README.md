# pages_demo

A Flutter app with Home, About, and Contact pages, a custom theme,
and a BottomNavigationBar synced with the in-page buttons.

## Run

This archive contains the Dart source only. Generate the platform
folders (android, ios, web, ...) once, then run:

    cd pages_demo
    flutter create .
    flutter pub get
    flutter run

`flutter create .` keeps the existing `lib/` and `pubspec.yaml` files.

## Use a local image

1. Put `home.jpg` in `assets/images/`.
2. Uncomment the `assets:` lines in `pubspec.yaml`.
3. In `lib/pages/home_page.dart`, replace `Image.network(...)` with
   `Image.asset('assets/images/home.jpg', fit: BoxFit.cover)`.
4. Run `flutter pub get` and fully restart the app.
