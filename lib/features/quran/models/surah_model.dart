class Surah {
  final int id;
  final int number;
  final String nameAr;
  final String nameEn;
  final int ayahCount;
  final String? englishNameTranslation;
  final String? revelationType;

  Surah({
    required this.id,
    required this.number,
    required this.nameAr,
    required this.nameEn,
    required this.ayahCount,
    this.englishNameTranslation,
    this.revelationType,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      id: json['id'] ?? 0,
      number: json['number'] ?? 0,
      nameAr: json['name_ar'] ?? json['name'] ?? '',
      nameEn: json['name_en'] ?? json['englishName'] ?? '',
      ayahCount: json['ayah_count'] ?? json['numberOfAyahs'] ?? 0,
      englishNameTranslation: json['englishNameTranslation'],
      revelationType: json['revelationType'],
    );
  }
}

class Ayah {
  final int id;
  final int number;
  final String text;
  final String? audio;

  Ayah({
    required this.id,
    required this.number,
    required this.text,
    this.audio,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      id: json['id'] ?? 0,
      number: json['number'] ?? 0,
      text: json['text'] ?? '',
      audio: json['audio'] ?? json['audio_url'],
    );
  }
}

class SurahDetail extends Surah {
  final List<Ayah> ayahs;

  SurahDetail({
    required super.id,
    required super.number,
    required super.nameAr,
    required super.nameEn,
    required super.ayahCount,
    required this.ayahs,
  });

  factory SurahDetail.fromJson(Map<String, dynamic> json) {
    return SurahDetail(
      id: json['id'] ?? 0,
      number: json['number'] ?? 0,
      nameAr: json['name_ar'] ?? '',
      nameEn: json['name_en'] ?? '',
      ayahCount: json['ayah_count'] ?? 0,
      ayahs: (json['ayahs'] as List?)?.map((e) => Ayah.fromJson(e)).toList() ?? [],
    );
  }
}
