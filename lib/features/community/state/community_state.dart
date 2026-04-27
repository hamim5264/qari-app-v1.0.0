import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/community_model.dart';
import '../service/community_service.dart';

class CommunityState {
  final List<Community> communities;
  final Community? selectedCommunity;
  final List<CommunityMember> members;
  final bool isLoading;
  final String? error;

  CommunityState({
    this.communities = const [],
    this.selectedCommunity,
    this.members = const [],
    this.isLoading = false,
    this.error,
  });

  CommunityState copyWith({
    List<Community>? communities,
    Community? selectedCommunity,
    List<CommunityMember>? members,
    bool? isLoading,
    String? error,
  }) {
    return CommunityState(
      communities: communities ?? this.communities,
      selectedCommunity: selectedCommunity ?? this.selectedCommunity,
      members: members ?? this.members,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class CommunityNotifier extends Notifier<CommunityState> {
  @override
  CommunityState build() {
    return CommunityState();
  }

  Future<void> fetchCommunities() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final communities = await ref.read(communityServiceProvider).getCommunities();
      state = state.copyWith(communities: communities, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchCommunityDetails(int id) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final community = await ref.read(communityServiceProvider).getCommunityDetails(id);
      final members = await ref.read(communityServiceProvider).getCommunityMembers(id);
      state = state.copyWith(selectedCommunity: community, members: members, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> createCommunity(String name, String description) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(communityServiceProvider).createCommunity(name: name, description: description);
      await fetchCommunities();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> joinCommunity(int id) async {
    try {
      await ref.read(communityServiceProvider).requestToJoin(id);
      await fetchCommunities();
    } catch (e) {}
  }
}

final communityProvider = NotifierProvider<CommunityNotifier, CommunityState>(CommunityNotifier.new);
