import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../service/auth_service.dart';

class AuthState {
  final bool isAuthenticated;
  final bool isOnboardingDone;
  final String? token;
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  AuthState({
    this.isAuthenticated = false,
    this.isOnboardingDone = false,
    this.token,
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isOnboardingDone,
    String? token,
    bool? isLoading,
    String? error,
    bool? isSuccess,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isOnboardingDone: isOnboardingDone ?? this.isOnboardingDone,
      token: token ?? this.token,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    _init();
    return AuthState(isLoading: true);
  }

  Future<void> _init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("access_token");
      final onboardingDone = prefs.getBool("onboarding_done") ?? false;
      
      state = state.copyWith(
        token: token,
        isAuthenticated: token != null,
        isOnboardingDone: onboardingDone,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    try {
      final response = await ref.read(authServiceProvider).login(email: email, password: password);
      final token = response.data["access_token"];
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("access_token", token);
      
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        token: token,
        isSuccess: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    try {
      await ref.read(authServiceProvider).register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      // Automatically login after successful registration
      await login(email: email, password: password);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> forgotPassword(String email) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    try {
      await ref.read(authServiceProvider).forgotPassword(email);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> resetPassword(String token, String newPassword) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    try {
      await ref.read(authServiceProvider).resetPassword(token: token, newPassword: newPassword);
      state = state.copyWith(isLoading: false, isSuccess: true);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void setOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("onboarding_done", true);
    state = state.copyWith(isOnboardingDone: true);
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("access_token");
    state = state.copyWith(isAuthenticated: false, token: null);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
