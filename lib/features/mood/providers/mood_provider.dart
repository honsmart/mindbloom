import 'package:flutter/foundation.dart';
import '../../../core/models/mood_model.dart';
import '../../../core/services/storage_service.dart';

class MoodProvider extends ChangeNotifier {
  List<MoodEntry> _entries = [];
  List<int> _pendingAnswers = [];

  List<MoodEntry> get entries => _entries;
  MoodEntry? get latestEntry => _entries.isNotEmpty ? _entries.first : null;
  List<int> get pendingAnswers => _pendingAnswers;

  MoodProvider() {
    _load();
  }

  void _load() {
    _entries = StorageService.instance.getMoodEntries();
    notifyListeners();
  }

  void setPendingAnswers(List<int> answers) {
    _pendingAnswers = answers;
    notifyListeners();
  }

  Future<void> saveEntry(MoodEntry entry) async {
    await StorageService.instance.saveMoodEntry(entry);
    _load();
  }

  MoodEntry? entryForDate(DateTime date) {
    try {
      return _entries.firstWhere(
        (e) =>
            e.date.year == date.year &&
            e.date.month == date.month &&
            e.date.day == date.day,
      );
    } catch (_) {
      return null;
    }
  }

  /// Returns last N entries (sorted newest first)
  List<MoodEntry> recentEntries({int count = 7}) {
    return _entries.take(count).toList();
  }

  /// Average score over last N days
  double averageScore({int days = 7}) {
    final recent = recentEntries(count: days);
    if (recent.isEmpty) return 0;
    final total = recent.fold<int>(0, (sum, e) => sum + e.overallScore);
    return total / recent.length;
  }
}
