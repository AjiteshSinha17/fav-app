# Derived state review

The full item list should be the source of truth. A future refactor could derive visible items from the active search and favorite filter instead of maintaining independently mutable copies.

Review sequence: load sample items, search for a name, toggle its favorite status, switch to Favorites, then clear the query. Check that the full list retains all items and that visible results match both active filters. Document observed behavior before changing the notifier.

This is a design proposal, not an implemented refactor or test result.
