import 'package:flutter/foundation.dart';

import '../data/menu_repository.dart';
import 'menu_intent.dart';
import 'menu_state.dart';

/// Single entry point: [dispatch] applies intents and notifies listeners (MVI **Model**).
class MenuStore extends ChangeNotifier {
  MenuStore({MenuRepository? repository})
      : _repository = repository ?? MenuRepository();

  final MenuRepository _repository;

  MenuState _state = const MenuInitial();

  MenuState get state => _state;

  Future<void> dispatch(MenuIntent intent) async {
    switch (intent) {
      case LoadMenuIntent():
        await _load();
      case RetryMenuIntent():
        await _load();
      case SelectTabIntent(:final index):
        _selectTab(index);
    }
  }

  Future<void> _load() async {
    _state = const MenuLoading();
    notifyListeners();
    try {
      final tabs = await _repository.fetchHomeTopTabs();
      _state = MenuLoaded(tabs: tabs, selectedIndex: 0);
    } catch (e, st) {
      debugPrint('Menu load failed: $e\n$st');
      _state = MenuError(e.toString());
    }
    notifyListeners();
  }

  void _selectTab(int index) {
    final current = _state;
    if (current is! MenuLoaded) return;
    if (index < 0 || index >= current.tabs.length) return;
    if (index == current.selectedIndex) return;
    _state = current.copyWith(selectedIndex: index);
    notifyListeners();
  }
}
