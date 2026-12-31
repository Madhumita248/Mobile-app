import 'package:material_ui/material_ui.dart';

import '../models/emergency_contact.dart';
import '../models/learning_module.dart';
import '../models/user_preferences.dart';
import '../models/user_profile.dart';

/// Application-wide UI state (navigation tab, theme mode, profile, and preferences).
class AppState extends ChangeNotifier {
  int _selectedTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;
  bool _accessibilityMode = false;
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
  final Set<String> _completedLessonIds = <String>{};
  final List<EmergencyContact> _customEmergencyContacts = <EmergencyContact>[];

  int get selectedTabIndex => _selectedTabIndex;
  ThemeMode get themeMode => _themeMode;
  bool get accessibilityMode => _accessibilityMode;
  UserProfile get userProfile => _userProfile;
  UserPreferences get userPreferences => _userPreferences;
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  Set<String> get checkedPreventionTipIds =>
      Set.unmodifiable(_checkedPreventionTipIds);
  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);
  List<EmergencyContact> get customEmergencyContacts =>
      List.unmodifiable(_customEmergencyContacts);

  bool isTopicCompleted(String topicId) => _completedTopicIds.contains(topicId);
  bool isPreventionTipChecked(String tipId) =>
      _checkedPreventionTipIds.contains(tipId);
  bool isLessonCompleted(String lessonId) =>
      _completedLessonIds.contains(lessonId);

  int completedLessonsCountFor(LearningModule module) => module.lessons
      .where((lesson) => _completedLessonIds.contains(lesson.id))
      .length;

  bool isModuleCompleted(LearningModule module) =>
      module.lessons.isNotEmpty &&
      completedLessonsCountFor(module) == module.lessons.length;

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

  void setAccessibilityMode(bool enabled) {
    if (_accessibilityMode == enabled) return;
    _accessibilityMode = enabled;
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

  void completeLesson(String lessonId) {
    if (_completedLessonIds.add(lessonId)) {
      notifyListeners();
    }
  }

  void resetModuleProgress(LearningModule module) {
    final ids = module.lessons.map((l) => l.id).toSet();
    final before = _completedLessonIds.length;
    _completedLessonIds.removeAll(ids);
    if (_completedLessonIds.length != before) {
      notifyListeners();
    }
  }

  void addCustomEmergencyContact(EmergencyContact contact) {
    _customEmergencyContacts.add(contact);
    notifyListeners();
  }

  void removeCustomEmergencyContact(String id) {
    final before = _customEmergencyContacts.length;
    _customEmergencyContacts.removeWhere((contact) => contact.id == id);
    if (_customEmergencyContacts.length != before) {
      notifyListeners();
    }
  }
}
