 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/user.dart';

class AuthState {
  final bool isLoading;
  final bool hasError;
  final User? user;

  const AuthState({
    required this.isLoading,
    required this.hasError,
    this.user,
  });

  factory AuthState.initial() =>
      const AuthState(isLoading: false, hasError: false);

  AuthState copyWith({
    bool? isLoading,
    bool? hasError,
    User? user,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      user: user ?? this.user,
    );
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController();
});

class AuthController extends StateNotifier<AuthState> {
  AuthController() : super(AuthState.initial());

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      // TODO: panggil API login Express
      state = state.copyWith(
        isLoading: false,
        user: User(id: 'u1', name: 'Tok Patok User', email: email),
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, hasError: true);
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, hasError: false);
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      // TODO: panggil API register Express
      state = state.copyWith(
        isLoading: false,
        user: User(id: 'u1', name: name, email: email),
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, hasError: true);
    }
  }
}
