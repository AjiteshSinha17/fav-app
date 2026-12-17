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

## State invariants for code review

When reviewing notifier changes, check that filtering does not mutate the underlying full list, favorite changes are reflected in the currently displayed results, and clearing a search restores the appropriate results for the active filter. Treat these as intended invariants to verify, not guarantees about the current implementation. Include a combined search-and-favorite scenario in regression reviews because testing each interaction separately can miss inconsistent derived state.

## Sample data reset behavior

`HomeScreen` calls `addItems` from the floating action button. In `FavNotifier`, this method ignores its input list and replaces both lists with nine hard-coded items, restoring their initial favorite flags and clearing the provider search value. The search text field has no controller tied to that reset, so visible query text may remain while results reset. To review this behavior, load items, toggle MacBook Pro as a favorite, enter a search query, then press the add button again. Decide whether the button should explicitly reset sample data or preserve edits before changing implementation. These observations are from source inspection; the interaction has not been executed.

## Widget lifecycle review

When adding asynchronous item loading in the future, verify that leaving the screen before loading completes does not trigger UI updates on a disposed widget. Keep loading and error state explicit in the provider, and distinguish an empty result from a failed request. This is a proposed extension, not existing functionality.
