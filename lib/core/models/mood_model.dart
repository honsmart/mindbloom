class MoodEntry {
  final String id;
  final DateTime date;
  final int generalMood;      // 0=Very well, 1=Fairly well, 2=Kind of, 3=Poor, 4=Bad
  final int currentMood;
  final int sleepQuality;
  final int interestLevel;
  final int anxietyLevel;
  final List<String> selectedTags;
  final String comment;
  final int overallScore; // computed 0-100

  MoodEntry({
    required this.id,
    required this.date,
    required this.generalMood,
    required this.currentMood,
    required this.sleepQuality,
    required this.interestLevel,
    required this.anxietyLevel,
    required this.selectedTags,
    required this.comment,
  }) : overallScore = _computeScore(
            generalMood, currentMood, sleepQuality, interestLevel, anxietyLevel);

  static int _computeScore(int g, int c, int s, int i, int a) {
    // Lower index = better mood. Invert and normalize to 0-100
    final total = ((4 - g) + (4 - c) + (4 - s) + (4 - i) + (4 - a));
    return ((total / 20) * 100).round();
  }

  String get moodEmoji {
    switch (generalMood) {
      case 0: return '😄';
      case 1: return '🙂';
      case 2: return '😐';
      case 3: return '😕';
      default: return '😞';
    }
  }

  String get moodLabel {
    switch (generalMood) {
      case 0: return 'Very well';
      case 1: return 'Fairly well';
      case 2: return 'Kind of';
      case 3: return 'Poor';
      default: return 'Bad';
    }
  }

  String get sleepLabel {
    switch (sleepQuality) {
      case 0: return 'Great';
      case 1: return 'Good';
      case 2: return 'Okay';
      case 3: return 'Poor';
      default: return 'Bad';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'generalMood': generalMood,
        'currentMood': currentMood,
        'sleepQuality': sleepQuality,
        'interestLevel': interestLevel,
        'anxietyLevel': anxietyLevel,
        'selectedTags': selectedTags,
        'comment': comment,
      };

  factory MoodEntry.fromJson(Map<String, dynamic> json) => MoodEntry(
        id: json['id'] ?? '',
        date: DateTime.parse(json['date']),
        generalMood: json['generalMood'] ?? 0,
        currentMood: json['currentMood'] ?? 0,
        sleepQuality: json['sleepQuality'] ?? 0,
        interestLevel: json['interestLevel'] ?? 0,
        anxietyLevel: json['anxietyLevel'] ?? 0,
        selectedTags: List<String>.from(json['selectedTags'] ?? []),
        comment: json['comment'] ?? '',
      );
}
