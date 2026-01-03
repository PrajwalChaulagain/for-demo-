import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  static const _usersBox = 'users_box';
  static const _authBox = 'auth_box';

  Future<Box> _openUsers() async => await Hive.openBox(_usersBox);
  Future<Box> _openAuth() async => await Hive.openBox(_authBox);

  @override
  Future<void> register({required String email, required String passwordHash}) async {
    final users = await _openUsers();
    if (users.containsKey(email)) throw Exception('User already exists');

    await users.put(email, passwordHash);
  }

  @override
  Future<bool> login({required String email, required String passwordHash}) async {
    final users = await _openUsers();
    if (!users.containsKey(email)) return false;
    final storedHash = users.get(email) as String;
    if (storedHash != passwordHash) return false;

    final auth = await _openAuth();
    await auth.put('current_user', email);
    return true;
  }

  @override
  Future<void> logout() async {
    final auth = await _openAuth();
    await auth.delete('current_user');
  }

  @override
  Future<String?> getCurrentUserEmail() async {
    final auth = await _openAuth();
    return auth.get('current_user') as String?;
  }
}
