import 'package:shared_preferences/shared_preferences.dart';

import '../../core/error/failures.dart';
import '../../core/network/api_client.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences prefs;

  AuthRepositoryImpl({required this.remoteDataSource, required this.prefs});

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    final result = await remoteDataSource.login(
      email: email,
      password: password,
    );
    await prefs.setString(ApiClient.tokenKey, result.token);
    return result.user;
  }

  @override
  Future<UserEntity> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final result = await remoteDataSource.register(
      namaLengkap: namaLengkap,
      nim: nim,
      prodi: prodi,
      fakultas: fakultas,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
    await prefs.setString(ApiClient.tokenKey, result.token);
    return result.user;
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final token = prefs.getString(ApiClient.tokenKey);
    if (token == null || token.isEmpty) {
      return null;
    }

    try {
      return await remoteDataSource.getMe();
    } on Failure catch (e) {
      final msg = e.message.toLowerCase();
      if (msg.contains('token') || msg.contains('tidak ditemukan')) {
        await prefs.remove(ApiClient.tokenKey);
      }
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await prefs.remove(ApiClient.tokenKey);
  }
}
