import 'package:material_ui/material_ui.dart';

/// Application-wide UI state (navigation tab and theme mode).
class AppState extends ChangeNotifier {
  int _selectedTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;

  int get selectedTabIndex => _selectedTabIndex;
  ThemeMode get themeMode => _themeMode;

  void setSelectedTabIndex(int index) {
    if (_selectedTabIndex == index) return;
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }
}
