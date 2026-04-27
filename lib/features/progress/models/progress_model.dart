class UserProgress {
  final int surahsRead;
  final int totalSurahs;
  final TimeSpent timeSpent;
  final int currentStreak;
  final OverallProgress overallProgress;
  final Accuracy accuracy;
  final WeeklyActivity weeklyActivity;
  final List<dynamic> recentAchievements;

  UserProgress({
    required this.surahsRead,
    required this.totalSurahs,
    required this.timeSpent,
    required this.currentStreak,
    required this.overallProgress,
    required this.accuracy,
    required this.weeklyActivity,
    required this.recentAchievements,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      surahsRead: json['surahs_read'] ?? 0,
      totalSurahs: json['total_surahs'] ?? 114,
      timeSpent: TimeSpent.fromJson(json['time_spent'] ?? {}),
      currentStreak: json['current_streak'] ?? 0,
      overallProgress: OverallProgress.fromJson(json['overall_progress'] ?? {}),
      accuracy: Accuracy.fromJson(json['accuracy'] ?? {}),
      weeklyActivity: WeeklyActivity.fromJson(json['weekly_activity'] ?? {}),
      recentAchievements: json['recent_achievements'] ?? [],
    );
  }
}

class TimeSpent {
  final int hours;
  final int minutes;
  final String totalDisplay;

  TimeSpent({required this.hours, required this.minutes, required this.totalDisplay});

  factory TimeSpent.fromJson(Map<String, dynamic> json) {
    return TimeSpent(
      hours: json['hours'] ?? 0,
      minutes: json['minutes'] ?? 0,
      totalDisplay: json['total_display'] ?? "0m",
    );
  }
}

class OverallProgress {
  final int ayahsRecited;
  final int totalAyahs;
  final double percentage;

  OverallProgress({required this.ayahsRecited, required this.totalAyahs, required this.percentage});

  factory OverallProgress.fromJson(Map<String, dynamic> json) {
    return OverallProgress(
      ayahsRecited: json['ayahs_recited'] ?? 0,
      totalAyahs: json['total_ayahs'] ?? 6236,
      percentage: (json['percentage'] ?? 0).toDouble(),
    );
  }
}

class Accuracy {
  final double average;
  final int totalRecitations;
  final int correctRecitations;

  Accuracy({required this.average, required this.totalRecitations, required this.correctRecitations});

  factory Accuracy.fromJson(Map<String, dynamic> json) {
    return Accuracy(
      average: (json['average'] ?? 0).toDouble(),
      totalRecitations: json['total_recitations'] ?? 0,
      correctRecitations: json['correct_recitations'] ?? 0,
    );
  }
}

class WeeklyActivity {
  final Map<String, int> data;
  final String totalTime;

  WeeklyActivity({required this.data, required this.totalTime});

  factory WeeklyActivity.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> rawData = json['data'] ?? {};
    return WeeklyActivity(
      data: rawData.map((key, value) => MapEntry(key, value as int)),
      totalTime: json['total_time'] ?? "0m",
    );
  }
}
