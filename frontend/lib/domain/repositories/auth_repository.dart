import '../entities/user.dart';

abstract class AuthRepository {
  Future<UserEntity> login({required String email, required String password});

  Future<UserEntity> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
    required String confirmPassword,
  });

  Future<UserEntity?> getCurrentUser();

  Future<void> logout();
}