import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../../core/utils/security.dart';

class AuthState {
  final bool isAuthenticated;
  final String? email;
  final String? error;

  AuthState({required this.isAuthenticated, this.email, this.error});

  AuthState copyWith({bool? isAuthenticated, String? email, String? error}) =>
      AuthState(
        isAuthenticated: isAuthenticated ?? this.isAuthenticated,
        email: email ?? this.email,
        error: error,
      );
}

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepositoryImpl());

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.read(authRepositoryProvider);
  return AuthNotifier(repo);
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repo;

  AuthNotifier(this._repo) : super(AuthState(isAuthenticated: false, email: null));

  Future<void> loadCurrentUser() async {
    final email = await _repo.getCurrentUserEmail();
    if (email != null) {
      state = AuthState(isAuthenticated: true, email: email);
    } else {
      state = AuthState(isAuthenticated: false, email: null);
    }
  }

  Future<void> register({required String email, required String password}) async {
    try {
      final hash = hashPassword(password);
      await _repo.register(email: email, passwordHash: hash);
      state = AuthState(isAuthenticated: false, email: null);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<bool> login({required String email, required String password}) async {
    final hash = hashPassword(password);
    final ok = await _repo.login(email: email, passwordHash: hash);
    if (ok) {
      state = AuthState(isAuthenticated: true, email: email);
      return true;
    } else {
      state = state.copyWith(error: 'Invalid credentials');
      return false;
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    state = AuthState(isAuthenticated: false, email: null);
  }
}
