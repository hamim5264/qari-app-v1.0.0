import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/models/user_model.dart';
import '../models/user_settings.dart';
import '../service/user_service.dart';

class UserState {
  final UserModel? user;
  final UserSettings? settings;
  final bool isLoading;
  final String? error;
  final int profileImageTimestamp;

  UserState({
    this.user,
    this.settings,
    this.isLoading = false,
    this.error,
    this.profileImageTimestamp = 0,
  });

  UserState copyWith({
    UserModel? user,
    UserSettings? settings,
    bool? isLoading,
    String? error,
    int? profileImageTimestamp,
  }) {
    return UserState(
      user: user ?? this.user,
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      profileImageTimestamp: profileImageTimestamp ?? this.profileImageTimestamp,
    );
  }
}

class UserNotifier extends Notifier<UserState> {
  @override
  UserState build() {
    return UserState();
  }

  Future<void> fetchProfileAndSettings() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final user = await ref.read(userServiceProvider).getProfile();
      final settings = await ref.read(userServiceProvider).getSettings();
      state = state.copyWith(user: user, settings: settings, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateSettings(UserSettings settings) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final updatedSettings = await ref.read(userServiceProvider).updateSettings(settings);
      state = state.copyWith(settings: updatedSettings, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateLanguage(String langCode) async {
    if (state.settings == null) return;
    await updateSettings(state.settings!.copyWith(language: langCode));
  }

  Future<void> updateTheme(String theme) async {
    if (state.settings == null) return;
    await updateSettings(state.settings!.copyWith(theme: theme));
  }

  Future<void> uploadProfilePicture(String path) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(userServiceProvider).uploadProfilePicture(path);
      state = state.copyWith(profileImageTimestamp: DateTime.now().millisecondsSinceEpoch);
      await fetchProfileAndSettings();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deleteProfilePicture() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(userServiceProvider).deleteProfilePicture();
      await fetchProfileAndSettings();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final userProvider = NotifierProvider<UserNotifier, UserState>(UserNotifier.new);
