/// User / system events that drive state changes (MVI **Intent**).
sealed class MenuIntent {
  const MenuIntent();
}

/// Load tabs from remote API.
class LoadMenuIntent extends MenuIntent {
  const LoadMenuIntent();
}

/// User tapped a tab.
class SelectTabIntent extends MenuIntent {
  const SelectTabIntent(this.index);

  final int index;
}

/// Retry after error.
class RetryMenuIntent extends MenuIntent {
  const RetryMenuIntent();
}
