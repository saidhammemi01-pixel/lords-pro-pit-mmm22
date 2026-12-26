import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  AppState({this._prefs});

  static const _kLangKey = 'app_language_code';
  static const _kChecklistKey = 'progression_checklist_done';
  static const _kSpeedupsPrefix = 'speedup_count_';

  SharedPreferences? _prefs;
  String _languageCode = 'ar';
  final Set<String> _completedStepIds = <String>{};
  final Map<String, int> _speedupCounts = <String, int>{};

  int _activeTabIndex = 0;
  int _calculatorSubTabIndex = 0;
  Duration? _linkedTrainingDuration;

  String get languageCode => _languageCode;
  bool get isArabic => _languageCode == 'ar';
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  Set<String> get completedStepIds => Set.unmodifiable(_completedStepIds);
  int get activeTabIndex => _activeTabIndex;
  int get calculatorSubTabIndex => _calculatorSubTabIndex;
  Duration? get linkedTrainingDuration => _linkedTrainingDuration;

  int speedupCount(String id) => _speedupCounts[id] ?? 0;

  Map<String, int> get speedupCounts => Map.unmodifiable(_speedupCounts);

  Duration totalSpeedupDuration(List<(String id, int seconds)> items) {
    var totalSeconds = 0;
    for (final item in items) {
      totalSeconds += (_speedupCounts[item.$1] ?? 0) * item.$2;
    }
    return Duration(seconds: totalSeconds);
  }

  Future<void> load() async {
    _prefs ??= await SharedPreferences.getInstance();
    final savedLang = _prefs?.getString(_kLangKey);
    if (savedLang == 'ar' || savedLang == 'en') {
      _languageCode = savedLang!;
    }
    final savedDone = _prefs?.getStringList(_kChecklistKey);
    if (savedDone != null) {
      _completedStepIds
        ..clear()
        ..addAll(savedDone);
    }
    final keys = _prefs?.getKeys() ?? const <String>{};
    for (final key in keys) {
      if (key.startsWith(_kSpeedupsPrefix)) {
        final id = key.substring(_kSpeedupsPrefix.length);
        _speedupCounts[id] = _prefs?.getInt(key) ?? 0;
      }
    }
    notifyListeners();
  }

  void toggleLanguage() {
    setLanguage(isArabic ? 'en' : 'ar');
  }

  void setLanguage(String code) {
    if (code != 'ar' && code != 'en') return;
    if (_languageCode == code) return;
    _languageCode = code;
    _prefs?.setString(_kLangKey, code);
    notifyListeners();
  }

  void setActiveTab(int index) {
    if (_activeTabIndex == index) return;
    _activeTabIndex = index;
    notifyListeners();
  }

  void setCalculatorSubTab(int index) {
    if (_calculatorSubTabIndex == index) return;
    _calculatorSubTabIndex = index;
    notifyListeners();
  }

  void sendTrainingDurationToSpeedups(Duration duration) {
    _linkedTrainingDuration = duration;
    _activeTabIndex = 1;
    _calculatorSubTabIndex = 1;
    notifyListeners();
  }

  void clearLinkedTrainingDuration() {
    _linkedTrainingDuration = null;
    notifyListeners();
  }

  bool isStepCompleted(String id) => _completedStepIds.contains(id);

  void toggleStep(String id) {
    if (_completedStepIds.contains(id)) {
      _completedStepIds.remove(id);
    } else {
      _completedStepIds.add(id);
    }
    _prefs?.setStringList(_kChecklistKey, _completedStepIds.toList());
    notifyListeners();
  }

  void resetChecklist() {
    _completedStepIds.clear();
    _prefs?.remove(_kChecklistKey);
    notifyListeners();
  }

  void setSpeedupCount(String id, int count) {
    final safe = count < 0 ? 0 : (count > 999999 ? 999999 : count);
    _speedupCounts[id] = safe;
    _prefs?.setInt('$_kSpeedupsPrefix$id', safe);
    notifyListeners();
  }

  void resetSpeedups() {
    for (final key in _speedupCounts.keys) {
      _prefs?.remove('$_kSpeedupsPrefix$key');
    }
    _speedupCounts.clear();
    notifyListeners();
  }
}
