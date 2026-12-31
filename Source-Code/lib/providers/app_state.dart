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
  final Set<String> _completedTopicIds = <String>{};
  final Set<String> _checkedPreventionTipIds = <String>{};

  int get selectedTabIndex => _selectedTabIndex;
  ThemeMode get themeMode => _themeMode;
  UserProfile get userProfile => _userProfile;
  UserPreferences get userPreferences => _userPreferences;
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  Set<String> get checkedPreventionTipIds =>
      Set.unmodifiable(_checkedPreventionTipIds);

  bool isTopicCompleted(String topicId) => _completedTopicIds.contains(topicId);
  bool isPreventionTipChecked(String tipId) =>
      _checkedPreventionTipIds.contains(tipId);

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

  void toggleTopicCompleted(String topicId) {
    if (!_completedTopicIds.add(topicId)) {
      _completedTopicIds.remove(topicId);
    }
    notifyListeners();
  }

  void togglePreventionTip(String tipId) {
    if (!_checkedPreventionTipIds.add(tipId)) {
      _checkedPreventionTipIds.remove(tipId);
    }
    notifyListeners();
  }

  void resetPreventionTips() {
    if (_checkedPreventionTipIds.isEmpty) return;
    _checkedPreventionTipIds.clear();
    notifyListeners();
  }
}
