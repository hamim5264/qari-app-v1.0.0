import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../models/community_model.dart';

final communityServiceProvider = Provider<CommunityService>((ref) {
  return CommunityService(ref.watch(apiClientProvider));
});

class CommunityService {
  final Dio _dio;
  CommunityService(this._dio);

  Future<List<Community>> getCommunities() async {
    final response = await _dio.get("/community/communities");
    return (response.data as List).map((e) => Community.fromJson(e)).toList();
  }

  Future<Community> createCommunity({
    required String name,
    required String description,
    bool isPrivate = false,
    int maxMembers = 100,
  }) async {
    final response = await _dio.post(
      "/community/communities",
      data: {
        "name": name,
        "description": description,
        "is_private": isPrivate,
        "max_members": maxMembers,
      },
    );
    return Community.fromJson(response.data);
  }

  Future<Community> getCommunityDetails(int id) async {
    final response = await _dio.get("/community/communities/$id");
    return Community.fromJson(response.data);
  }

  Future<List<CommunityMember>> getCommunityMembers(int id) async {
    final response = await _dio.get("/community/communities/$id/members");
    return (response.data as List).map((e) => CommunityMember.fromJson(e)).toList();
  }

  Future<void> requestToJoin(int id) async {
    await _dio.post("/community/communities/$id/join-request");
  }

  Future<void> leaveCommunity(int id) async {
    await _dio.post("/community/communities/$id/leave");
  }

  Future<void> deleteCommunity(int id) async {
    await _dio.delete("/community/communities/$id");
  }

  Future<void> uploadCommunityImage(int id, String filePath) async {
    String fileName = filePath.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(filePath, filename: fileName),
    });
    await _dio.post("/community/communities/$id/upload-image", data: formData);
  }
}
