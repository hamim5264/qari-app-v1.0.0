class UserSettings {
  final double? textSize;
  final String? translationLanguage;
  final bool showTranslation;
  final String? audioVoice;
  final double? playbackSpeed;
  final bool autoPlayNext;
  final bool? notificationsEnabled;
  final String? dailyReminderTime;
  final String? theme;
  final String? language;
  final bool? showOnLeaderboard;
  final bool? profileVisibility;

  UserSettings({
    this.textSize,
    this.translationLanguage,
    this.showTranslation = false,
    this.audioVoice,
    this.playbackSpeed,
    this.autoPlayNext = true,
    this.notificationsEnabled,
    this.dailyReminderTime,
    this.theme,
    this.language,
    this.showOnLeaderboard,
    this.profileVisibility,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      textSize: json['text_size']?.toDouble(),
      translationLanguage: json['translation_language'],
      showTranslation: json['show_translation'] ?? false,
      audioVoice: json['audio_voice'],
      playbackSpeed: json['playback_speed']?.toDouble(),
      autoPlayNext: json['auto_play_next'] ?? true,
      notificationsEnabled: json['notifications_enabled'],
      dailyReminderTime: json['daily_reminder_time'],
      theme: json['theme'],
      language: json['language'],
      showOnLeaderboard: json['show_on_leaderboard'],
      profileVisibility: json['profile_visibility'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text_size': textSize,
      'translation_language': translationLanguage,
      'show_translation': showTranslation,
      'audio_voice': audioVoice,
      'playback_speed': playbackSpeed,
      'auto_play_next': autoPlayNext,
      'notifications_enabled': notificationsEnabled,
      'daily_reminder_time': dailyReminderTime,
      'theme': theme,
      'language': language,
      'show_on_leaderboard': showOnLeaderboard,
      'profile_visibility': profileVisibility,
    };
  }

  UserSettings copyWith({
    double? textSize,
    String? translationLanguage,
    bool? showTranslation,
    String? audioVoice,
    double? playbackSpeed,
    bool? autoPlayNext,
    bool? notificationsEnabled,
    String? dailyReminderTime,
    String? theme,
    String? language,
    bool? showOnLeaderboard,
    bool? profileVisibility,
  }) {
    return UserSettings(
      textSize: textSize ?? this.textSize,
      translationLanguage: translationLanguage ?? this.translationLanguage,
      showTranslation: showTranslation ?? this.showTranslation,
      audioVoice: audioVoice ?? this.audioVoice,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      autoPlayNext: autoPlayNext ?? this.autoPlayNext,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      dailyReminderTime: dailyReminderTime ?? this.dailyReminderTime,
      theme: theme ?? this.theme,
      language: language ?? this.language,
      showOnLeaderboard: showOnLeaderboard ?? this.showOnLeaderboard,
      profileVisibility: profileVisibility ?? this.profileVisibility,
    );
  }
}
