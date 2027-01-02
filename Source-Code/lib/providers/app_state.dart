import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_language.dart';
import '../models/emergency_contact.dart';
import '../models/learning_module.dart';
import '../models/safety_checklist_item.dart';
import '../models/user_preferences.dart';
import '../models/user_profile.dart';

/// Application-wide UI state (navigation tab, theme mode, profile, and preferences).
class AppState extends ChangeNotifier {
  AppState() {
    _loadFamilyPlan();
  }

  int _selectedTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;
  bool _accessibilityMode = false;
  String _languageCode = 'en';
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
  final Set<String> _bookmarkedTopicIds = <String>{};
  final Set<String> _checkedPreventionTipIds = <String>{};
  final Set<String> _completedLessonIds = <String>{};
  final List<EmergencyContact> _customEmergencyContacts = <EmergencyContact>[];
  final List<EmergencyContact> _familyEmergencyContacts = <EmergencyContact>[];
  String _familyMeetingLocation = '';
  final List<SafetyChecklistItem> _customChecklistItems =
      <SafetyChecklistItem>[];
  final Set<String> _checkedHouseholdItemIds = <String>{};
  DateTime? _lastChecklistCompletedAt;

  int get selectedTabIndex => _selectedTabIndex;
  ThemeMode get themeMode => _themeMode;
  bool get accessibilityMode => _accessibilityMode;
  String get languageCode => _languageCode;
  AppLanguage get selectedLanguage => appLanguageByCode(_languageCode);
  AppStrings get strings => AppStrings(_languageCode);
  UserProfile get userProfile => _userProfile;
  UserPreferences get userPreferences => _userPreferences;
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  Set<String> get bookmarkedTopicIds => Set.unmodifiable(_bookmarkedTopicIds);
  Set<String> get checkedPreventionTipIds =>
      Set.unmodifiable(_checkedPreventionTipIds);
  Set<String> get completedLessonIds => Set.unmodifiable(_completedLessonIds);
  List<EmergencyContact> get customEmergencyContacts =>
      List.unmodifiable(_customEmergencyContacts);
  List<EmergencyContact> get familyEmergencyContacts =>
      List.unmodifiable(_familyEmergencyContacts);
  String get familyMeetingLocation => _familyMeetingLocation;
  List<SafetyChecklistItem> get householdChecklistItems =>
      List.unmodifiable([...kDefaultHouseholdChecklist, ..._customChecklistItems]);
  Set<String> get checkedHouseholdItemIds =>
      Set.unmodifiable(_checkedHouseholdItemIds);
  DateTime? get lastChecklistCompletedAt => _lastChecklistCompletedAt;

  bool isHouseholdItemChecked(String id) =>
      _checkedHouseholdItemIds.contains(id);

  bool isTopicCompleted(String topicId) => _completedTopicIds.contains(topicId);
  bool isTopicBookmarked(String topicId) =>
      _bookmarkedTopicIds.contains(topicId);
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

  void setLanguageCode(String code) {
    final normalized = appLanguageByCode(code).code;
    if (_languageCode == normalized) return;
    _languageCode = normalized;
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

  void toggleTopicBookmarked(String topicId) {
    if (!_bookmarkedTopicIds.add(topicId)) {
      _bookmarkedTopicIds.remove(topicId);
    }
    notifyListeners();
  }

  void clearBookmarkedTopics() {
    if (_bookmarkedTopicIds.isEmpty) return;
    _bookmarkedTopicIds.clear();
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
    _persistContacts();
  }

  void removeCustomEmergencyContact(String id) {
    final before = _customEmergencyContacts.length;
    _customEmergencyContacts.removeWhere((contact) => contact.id == id);
    if (_customEmergencyContacts.length != before) {
      notifyListeners();
      _persistContacts();
    }
  }

  void updateFamilyMeetingLocation(String location) {
    final nextLocation = location.trim();
    if (_familyMeetingLocation == nextLocation) return;
    _familyMeetingLocation = nextLocation;
    notifyListeners();
    _persistFamilyPlan();
  }

  void addFamilyEmergencyContact(EmergencyContact contact) {
    _familyEmergencyContacts.add(contact);
    notifyListeners();
    _persistFamilyPlan();
  }

  void removeFamilyEmergencyContact(String id) {
    final before = _familyEmergencyContacts.length;
    _familyEmergencyContacts.removeWhere((contact) => contact.id == id);
    if (_familyEmergencyContacts.length != before) {
      notifyListeners();
      _persistFamilyPlan();
    }
  }

  Future<void> _loadFamilyPlan() async {
    final preferences = await SharedPreferences.getInstance();
    _familyMeetingLocation =
        preferences.getString('family_meeting_location') ?? '';
    _familyEmergencyContacts
      ..clear()
      ..addAll(
        _decodeContacts(preferences.getString('family_emergency_contacts')),
      );
    _customEmergencyContacts
      ..clear()
      ..addAll(
        _decodeContacts(preferences.getString('custom_emergency_contacts')),
      );
    notifyListeners();
  }

  Future<void> _persistFamilyPlan() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      'family_meeting_location',
      _familyMeetingLocation,
    );
    await preferences.setString(
      'family_emergency_contacts',
      jsonEncode(_familyEmergencyContacts.map(_encodeContact).toList()),
    );
  }

  Future<void> _persistContacts() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      'custom_emergency_contacts',
      jsonEncode(_customEmergencyContacts.map(_encodeContact).toList()),
    );
  }

  Map<String, dynamic> _encodeContact(EmergencyContact contact) => {
    'id': contact.id,
    'name': contact.name,
    'number': contact.number,
    'description': contact.description,
    'availability': contact.availability,
    'isVerified': contact.isVerified,
    'isCustom': contact.isCustom,
  };

  List<EmergencyContact> _decodeContacts(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final values = jsonDecode(raw) as List<dynamic>;
      return values
          .whereType<Map>()
          .map(
            (value) => EmergencyContact(
              id: value['id'] as String,
              name: value['name'] as String,
              number: value['number'] as String,
              description:
                  (value['description'] as String?) ??
                  'Saved emergency contact.',
              category: ContactCategory.personal,
              availability: (value['availability'] as String?) ?? 'Saved',
              isVerified: value['isVerified'] as bool? ?? false,
              isCustom: value['isCustom'] as bool? ?? true,
            ),
          )
          .toList();
    } catch (_) {
      return const [];
    }
  }

  void toggleHouseholdItem(String id) {
    if (!_checkedHouseholdItemIds.add(id)) {
      _checkedHouseholdItemIds.remove(id);
    }
    notifyListeners();
  }

  void addCustomChecklistItem(SafetyChecklistItem item) {
    _customChecklistItems.add(item);
    notifyListeners();
  }

  void removeCustomChecklistItem(String id) {
    final before = _customChecklistItems.length;
    _customChecklistItems.removeWhere((item) => item.id == id);
    _checkedHouseholdItemIds.remove(id);
    if (_customChecklistItems.length != before) {
      notifyListeners();
    }
  }

  void markHouseholdChecklistComplete() {
    _lastChecklistCompletedAt = DateTime.now();
    notifyListeners();
  }

  void resetHouseholdChecklist() {
    if (_checkedHouseholdItemIds.isEmpty) return;
    _checkedHouseholdItemIds.clear();
    notifyListeners();
  }
}
