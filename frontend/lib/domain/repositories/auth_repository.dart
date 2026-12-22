import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login({required String email, required String password});

  Future<void> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
  });

  Future<void> logout();
}
