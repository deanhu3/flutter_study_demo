import '../data/zaobao_menu_models.dart';

/// Immutable UI state for the navigation menu (MVI **State**).
sealed class MenuState {
  const MenuState();
}

/// Initial / idle before first load.
class MenuInitial extends MenuState {
  const MenuInitial();
}

class MenuLoading extends MenuState {
  const MenuLoading();
}

class MenuLoaded extends MenuState {
  const MenuLoaded({
    required this.tabs,
    required this.selectedIndex,
  });

  final List<NavMenuItem> tabs;
  final int selectedIndex;

  NavMenuItem? get selectedTab =>
      (selectedIndex >= 0 && selectedIndex < tabs.length)
          ? tabs[selectedIndex]
          : null;

  MenuLoaded copyWith({
    List<NavMenuItem>? tabs,
    int? selectedIndex,
  }) {
    return MenuLoaded(
      tabs: tabs ?? this.tabs,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}

class MenuError extends MenuState {
  const MenuError(this.message);

  final String message;
}
