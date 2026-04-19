import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SleepEntry {
  final DateTime date;
  final double hours;
  final int quality; // 0=Poor, 1=Fair, 2=Good, 3=Great

  SleepEntry({required this.date, required this.hours, required this.quality});

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'hours': hours,
        'quality': quality,
      };

  factory SleepEntry.fromJson(Map<String, dynamic> j) => SleepEntry(
        date: DateTime.parse(j['date']),
        hours: (j['hours'] as num).toDouble(),
        quality: j['quality'] ?? 2,
      );
}

class GrowthProvider extends ChangeNotifier {
  static const _keySleep = 'sleep_entries';
  static const _keyHealthScore = 'health_score';

  List<SleepEntry> _sleepEntries = [];
  double _healthScore = 72;

  List<SleepEntry> get sleepEntries => _sleepEntries;
  double get healthScore => _healthScore;

  GrowthProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keySleep);
    if (raw != null) {
      final list = jsonDecode(raw) as List;
      _sleepEntries = list.map((e) => SleepEntry.fromJson(e)).toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    }
    _healthScore = prefs.getDouble(_keyHealthScore) ?? 72;
    notifyListeners();
  }

  Future<void> logSleep(double hours, int quality) async {
    final prefs = await SharedPreferences.getInstance();
    final entry = SleepEntry(date: DateTime.now(), hours: hours, quality: quality);
    _sleepEntries.removeWhere(
      (e) =>
          e.date.year == entry.date.year &&
          e.date.month == entry.date.month &&
          e.date.day == entry.date.day,
    );
    _sleepEntries.insert(0, entry);
    await prefs.setString(
      _keySleep,
      jsonEncode(_sleepEntries.map((e) => e.toJson()).toList()),
    );
    _updateHealthScore();
    notifyListeners();
  }

  void _updateHealthScore() {
    if (_sleepEntries.isEmpty) return;
    final recent = _sleepEntries.take(7).toList();
    final avgHours = recent.fold<double>(0, (s, e) => s + e.hours) / recent.length;
    final avgQuality = recent.fold<int>(0, (s, e) => s + e.quality) / recent.length;
    // Normalize to 0-100
    final sleepScore = ((avgHours / 9.0).clamp(0, 1) * 60) +
        (avgQuality / 3.0 * 40);
    _healthScore = sleepScore.clamp(0, 100);
  }

  List<SleepEntry> recentSleep({int days = 7}) =>
      _sleepEntries.take(days).toList();

  double get avgSleepHours {
    if (_sleepEntries.isEmpty) return 0;
    final recent = _sleepEntries.take(7).toList();
    return recent.fold<double>(0, (s, e) => s + e.hours) / recent.length;
  }
}
