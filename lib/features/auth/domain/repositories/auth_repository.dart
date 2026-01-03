abstract class AuthRepository {
  /// Registers a user. Throws an exception when registration fails (e.g. user exists)
  Future<void> register({required String email, required String passwordHash});

  /// Returns true when credentials valid
  Future<bool> login({required String email, required String passwordHash});

  /// Logs out current user
  Future<void> logout();

  /// Returns currently logged in user email or null
  Future<String?> getCurrentUserEmail();
}
