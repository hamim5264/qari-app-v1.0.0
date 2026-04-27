import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';

final voiceServiceProvider = Provider<VoiceService>((ref) {
  return VoiceService(ref.watch(apiClientProvider));
});

class VoiceService {
  final Dio _dio;
  VoiceService(this._dio);

  Future<Map<String, dynamic>> evaluateRecitation({
    required int surahNumber,
    required int ayahStart,
    required int ayahEnd,
    required String filePath,
  }) async {
    final bytes = await File(filePath).readAsBytes();
    final base64Audio = base64Encode(bytes);

    final response = await _dio.post(
      "/voice/api/recite/evaluate",
      queryParameters: {
        "surah_number": surahNumber,
        "ayah_start": ayahStart,
        "ayah_end": ayahEnd,
        "audio_base64": base64Audio,
      },
    );
    
    return response.data;
  }
}
