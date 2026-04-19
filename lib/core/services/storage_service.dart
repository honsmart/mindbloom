import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/mood_model.dart';
import '../models/chat_message_model.dart';

class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  static const String _keyUser = 'user';
  static const String _keyMoodEntries = 'mood_entries';
  static const String _keyChatHistory = 'chat_history';
  static const String _keyOnboardingDone = 'onboarding_done';
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyDailyAssertion = 'daily_assertion_index';
  static const String _keyBloomerIntroSeen = 'bloomer_intro_seen';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── User ──────────────────────────────────────────────────────
  Future<void> saveUser(UserModel user) async {
    await _prefs.setString(_keyUser, jsonEncode(user.toJson()));
  }

  UserModel? getUser() {
    final str = _prefs.getString(_keyUser);
    if (str == null) return null;
    return UserModel.fromJson(jsonDecode(str));
  }

  Future<void> setLoggedIn(bool value) async {
    await _prefs.setBool(_keyIsLoggedIn, value);
  }

  bool get isLoggedIn => _prefs.getBool(_keyIsLoggedIn) ?? false;

  // ── Onboarding ─────────────────────────────────────────────────
  Future<void> setOnboardingDone() async {
    await _prefs.setBool(_keyOnboardingDone, true);
  }

  bool get isOnboardingDone => _prefs.getBool(_keyOnboardingDone) ?? false;

  // ── Mood Entries ───────────────────────────────────────────────
  Future<void> saveMoodEntry(MoodEntry entry) async {
    final entries = getMoodEntries();
    // Replace if same day exists
    entries.removeWhere(
      (e) =>
          e.date.year == entry.date.year &&
          e.date.month == entry.date.month &&
          e.date.day == entry.date.day,
    );
    entries.add(entry);
    await _prefs.setString(
      _keyMoodEntries,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }

  List<MoodEntry> getMoodEntries() {
    final str = _prefs.getString(_keyMoodEntries);
    if (str == null) return [];
    final list = jsonDecode(str) as List;
    return list.map((e) => MoodEntry.fromJson(e)).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  MoodEntry? getMoodEntryForDate(DateTime date) {
    final entries = getMoodEntries();
    try {
      return entries.firstWhere(
        (e) =>
            e.date.year == date.year &&
            e.date.month == date.month &&
            e.date.day == date.day,
      );
    } catch (_) {
      return null;
    }
  }

  // ── Chat History ───────────────────────────────────────────────
  Future<void> saveChatHistory(List<ChatMessage> messages) async {
    final toSave = messages.where((m) => !m.isLoading).toList();
    await _prefs.setString(
      _keyChatHistory,
      jsonEncode(toSave.map((m) => m.toJson()).toList()),
    );
  }

  List<ChatMessage> getChatHistory() {
    final str = _prefs.getString(_keyChatHistory);
    if (str == null) return [];
    final list = jsonDecode(str) as List;
    return list.map((e) => ChatMessage.fromJson(e)).toList();
  }

  Future<void> clearChatHistory() async {
    await _prefs.remove(_keyChatHistory);
  }

  // ── Daily Assertion ────────────────────────────────────────────
  Future<void> saveAssertionIndex(int index) async {
    await _prefs.setInt(_keyDailyAssertion, index);
  }

  int get assertionIndex => _prefs.getInt(_keyDailyAssertion) ?? 0;

  // ── Bloomer Intro ──────────────────────────────────────────────
  bool get hasSeenBloomerIntro => _prefs.getBool(_keyBloomerIntroSeen) ?? false;

  Future<void> setBloomerIntroSeen(bool value) async {
    await _prefs.setBool(_keyBloomerIntroSeen, value);
  }

  // ── Clear all ──────────────────────────────────────────────────
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
