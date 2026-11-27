# Picsum Gallery

A clean Flutter app that fetches images from `https://picsum.photos/v2/list` and displays them in a responsive grid.

## Features
- Responsive grid (2 / 3 / 4 columns by screen width)
- Infinite scroll pagination (`?page=&limit=`)
- Pull-to-refresh
- Loading, error and retry states
- Cached images with placeholders
- Detail screen with Hero animation and pinch-to-zoom
- Light and dark themes

## State management
`provider` (`ChangeNotifier`) in `lib/providers/photo_provider.dart`.

## Structure
```
lib/
  main.dart
  models/photo.dart
  services/photo_service.dart
  providers/photo_provider.dart
  screens/photo_list_screen.dart
  screens/photo_detail_screen.dart
  widgets/photo_card.dart
```

## Run
```bash
flutter create .      # generates android/ios/web platform folders (first time only)
flutter pub get
flutter run
```

> Android: `flutter create .` already adds the INTERNET permission for release builds.
