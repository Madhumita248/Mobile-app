/// Represents a supported UI language in GasGuard.
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
  });

  final String code;
  final String name;
  final String nativeName;
}

/// Supported languages sorted alphabetically by English display name.
const List<AppLanguage> kSupportedLanguages = [
  AppLanguage(code: 'bn', name: 'Bengali', nativeName: 'বাংলা'),
  AppLanguage(code: 'en', name: 'English', nativeName: 'English'),
  AppLanguage(code: 'gu', name: 'Gujarati', nativeName: 'ગુજરાતી'),
  AppLanguage(code: 'hi', name: 'Hindi', nativeName: 'हिन्दी'),
  AppLanguage(code: 'kn', name: 'Kannada', nativeName: 'ಕನ್ನಡ'),
  AppLanguage(code: 'ml', name: 'Malayalam', nativeName: 'മലയാളം'),
  AppLanguage(code: 'mr', name: 'Marathi', nativeName: 'मराठी'),
  AppLanguage(code: 'ta', name: 'Tamil', nativeName: 'தமிழ்'),
  AppLanguage(code: 'te', name: 'Telugu', nativeName: 'తెలుగు'),
];

/// Returns the [AppLanguage] matching [code], defaulting to English.
AppLanguage appLanguageByCode(String code) {
  return kSupportedLanguages.firstWhere(
    (lang) => lang.code == code,
    orElse: () => kSupportedLanguages.firstWhere((lang) => lang.code == 'en'),
  );
}

/// Lightweight localized labels applied throughout the GasGuard UI.
class AppStrings {
  const AppStrings(this.languageCode);

  final String languageCode;

  String _pick(Map<String, String> values) =>
      values[languageCode] ?? values['en']!;

  String get home => _pick(const {
        'en': 'Home',
        'ta': 'முகப்பு',
        'hi': 'होम',
        'ml': 'ഹോം',
        'kn': 'ಹೋಮ್',
        'te': 'హోమ్',
        'bn': 'হোম',
        'gu': 'હોમ',
        'mr': 'होम',
      });

  String get learn => _pick(const {
        'en': 'Learn',
        'ta': 'கற்று',
        'hi': 'सीखें',
        'ml': 'പഠിക്കുക',
        'kn': 'ಕಲಿ',
        'te': 'నేర్చుకో',
        'bn': 'শিখুন',
        'gu': 'શીખો',
        'mr': 'शिका',
      });

  String get quiz => _pick(const {
        'en': 'Quiz',
        'ta': 'வினாடி வினா',
        'hi': 'क्विज़',
        'ml': 'ക്വിസ്',
        'kn': 'ಕ್ವಿಜ್',
        'te': 'క్విజ్',
        'bn': 'কুইজ',
        'gu': 'ક્વિઝ',
        'mr': 'क्विझ',
      });

  String get profile => _pick(const {
        'en': 'Profile',
        'ta': 'சுயவிவரம்',
        'hi': 'प्रोफ़ाइल',
        'ml': 'പ്രൊഫൈൽ',
        'kn': 'ಪ್ರೊಫೈಲ್',
        'te': 'ప్రొఫైల్',
        'bn': 'প্রোফাইল',
        'gu': 'પ્રોફાઇલ',
        'mr': 'प्रोफाइल',
      });

  String get settings => _pick(const {
        'en': 'Settings',
        'ta': 'அமைப்புகள்',
        'hi': 'सेटिंग्स',
        'ml': 'ക്രമീകരണങ്ങൾ',
        'kn': 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
        'te': 'సెట్టింగ్‌లు',
        'bn': 'সেটিংস',
        'gu': 'સેટિંગ્સ',
        'mr': 'सेटिंग्ज',
      });

  String get language => _pick(const {
        'en': 'Language',
        'ta': 'மொழி',
        'hi': 'भाषा',
        'ml': 'ഭാഷ',
        'kn': 'ಭಾಷೆ',
        'te': 'భాష',
        'bn': 'ভাষা',
        'gu': 'ભાષા',
        'mr': 'भाषा',
      });
}
