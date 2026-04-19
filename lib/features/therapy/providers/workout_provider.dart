import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WorkoutSession {
  final String id;
  final String name;
  final DateTime date;
  final int durationMinutes;
  final int caloriesBurned;

  WorkoutSession({
    required this.id,
    required this.name,
    required this.date,
    required this.durationMinutes,
    required this.caloriesBurned,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'date': date.toIso8601String(),
        'durationMinutes': durationMinutes,
        'caloriesBurned': caloriesBurned,
      };

  factory WorkoutSession.fromJson(Map<String, dynamic> j) => WorkoutSession(
        id: j['id'],
        name: j['name'],
        date: DateTime.parse(j['date']),
        durationMinutes: j['durationMinutes'],
        caloriesBurned: j['caloriesBurned'],
      );
}

class WorkoutProvider extends ChangeNotifier {
  static const _key = 'workout_sessions';
  List<WorkoutSession> _sessions = [];

  List<WorkoutSession> get sessions => _sessions;
  int get totalCalories => _sessions.fold(0, (s, e) => s + e.caloriesBurned);
  int get totalMinutes => _sessions.fold(0, (s, e) => s + e.durationMinutes);

  WorkoutProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      final list = jsonDecode(raw) as List;
      _sessions = list.map((e) => WorkoutSession.fromJson(e)).toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    }
    notifyListeners();
  }

  Future<void> logWorkout({
    required String name,
    required int durationMinutes,
    required int caloriesBurned,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final session = WorkoutSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      date: DateTime.now(),
      durationMinutes: durationMinutes,
      caloriesBurned: caloriesBurned,
    );
    _sessions.insert(0, session);
    await prefs.setString(
      _key,
      jsonEncode(_sessions.map((e) => e.toJson()).toList()),
    );
    notifyListeners();
  }
}
