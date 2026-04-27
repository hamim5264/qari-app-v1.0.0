class Reciter {
  final String id;
  final String name;
  final String? language;
  final String? style;
  final bool isPremium;
  final bool isLocked;

  Reciter({
    required this.id,
    required this.name,
    this.language,
    this.style,
    this.isPremium = false,
    this.isLocked = false,
  });

  factory Reciter.fromJson(Map<String, dynamic> json) {
    return Reciter(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      language: json['language'],
      style: json['style'],
      isPremium: json['premium'] ?? false,
      isLocked: json['locked'] ?? false,
    );
  }
}

class Recitation {
  final int surahNumber;
  final String surahName;
  final String surahNameEnglish;
  final Reciter reciter;
  final List<AyahAudio> audioFiles;

  Recitation({
    required this.surahNumber,
    required this.surahName,
    required this.surahNameEnglish,
    required this.reciter,
    required this.audioFiles,
  });

  factory Recitation.fromJson(Map<String, dynamic> json) {
    return Recitation(
      surahNumber: json['surah_number'] ?? 0,
      surahName: json['surah_name'] ?? '',
      surahNameEnglish: json['surah_name_english'] ?? '',
      reciter: Reciter.fromJson(json['reciter'] ?? {}),
      audioFiles: (json['audio_files'] as List?)?.map((e) => AyahAudio.fromJson(e)).toList() ?? [],
    );
  }
}

class AyahAudio {
  final int ayahNumber;
  final String audioUrl;
  final String text;

  AyahAudio({
    required this.ayahNumber,
    required this.audioUrl,
    required this.text,
  });

  factory AyahAudio.fromJson(Map<String, dynamic> json) {
    return AyahAudio(
      ayahNumber: json['ayah_number'] ?? json['index'] ?? 0,
      audioUrl: json['audio_url'] ?? json['url'] ?? '',
      text: json['text'] ?? '',
    );
  }
}
