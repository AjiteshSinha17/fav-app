# Fav App

A Flutter practice project demonstrating favorite-item state management with Riverpod.

## Features

- Load a sample list of laptop items using the floating action button.
- Toggle an item's favorite status by tapping it.
- Search by item name (case-insensitive).
- Switch between all items and favorites using the menu.

## Architecture

| Path | Responsibility |
| --- | --- |
| `lib/main.dart` | Application entry point |
| `lib/home_screen.dart` | Search, list and favorite interactions |
| `lib/model/` | Item model |
| `lib/provider/` | Riverpod state and notifier |

The notifier maintains the full list, filtered list and active search/filter value. The sample data is initialized in memory; persistence is not claimed.

## Local development

Use Flutter with a Dart SDK compatible with `^3.8.1` in `pubspec.yaml`.

```sh
flutter pub get
flutter run
```

## Review checklist

- Load sample items and verify the list appears.
- Search for a known name using different capitalization.
- Toggle a favorite and check the icon.
- Select Favorites and then All Items.
- Run `flutter analyze` and `flutter test` before proposing code changes.

The checklist describes recommended verification, not recorded test results.

## State transition regression scenarios

| Action sequence | Expected behavior to verify |
| --- | --- |
| Load items, search with mixed case | Matching names are shown regardless of capitalization. |
| Search for an absent name, clear search | Empty results are replaced by the full list. |
| Mark an item favorite, switch to Favorites | The selected item appears in the filtered list. |
| Remove a favorite while viewing Favorites | The item disappears from that view without deleting it from the full list. |

These are manual regression scenarios, not executed test results. Record discrepancies before changing notifier logic.
