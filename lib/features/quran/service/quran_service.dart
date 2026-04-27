import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../models/surah_model.dart';
import '../models/recitation_model.dart';

final quranServiceProvider = Provider<QuranService>((ref) {
  return QuranService(ref.watch(apiClientProvider));
});

class QuranService {
  final Dio _dio;
  QuranService(this._dio);

  Future<List<Surah>> getSurahs() async {
    final response = await _dio.get("/surahs");
    final List data = response.data ?? [];
    return data.map((e) => Surah.fromJson(e)).toList();
  }

  Future<SurahDetail> getSurah(int number) async {
    final response = await _dio.get("/surahs/$number");
    return SurahDetail.fromJson(response.data);
  }

  Future<List<Reciter>> getReciters() async {
    final response = await _dio.get("/recitation/reciters");
    final List data = response.data['reciters'] ?? [];
    return data.map((e) => Reciter.fromJson(e)).toList();
  }

  Future<Recitation> getRecitation(int surahNumber, String reciterId) async {
    final response = await _dio.get(
      "/recitation/surah/$surahNumber/recitation",
      queryParameters: {"reciter": reciterId},
    );
    return Recitation.fromJson(response.data);
  }

  Future<Map<String, dynamic>> getSurahInfo(int surahNumber) async {
    final response = await _dio.get("/recitation/surah/$surahNumber/info");
    return response.data;
  }
}
