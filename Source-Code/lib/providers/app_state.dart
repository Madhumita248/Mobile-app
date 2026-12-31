import 'package:material_ui/material_ui.dart';

import '../models/user_preferences.dart';
import '../models/user_profile.dart';

/// Application-wide UI state (navigation tab, theme mode, profile, and preferences).
class AppState extends ChangeNotifier {
  int _selectedTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;
  UserProfile _userProfile = const UserProfile(
    name: 'GasGuard Member',
    email: 'member@gasguard.local',
    mobile: '',
    address: '',
    householdSize: 4,
    emergencyContact: '',
  );
  UserPreferences _userPreferences = const UserPreferences();

  int get selectedTabIndex => _selectedTabIndex;
  ThemeMode get themeMode => _themeMode;
  UserProfile get userProfile => _userProfile;
  UserPreferences get userPreferences => _userPreferences;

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

  void updateUserProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }

  void updateUserPreferences(UserPreferences preferences) {
    _userPreferences = preferences;
    notifyListeners();
  }
}
