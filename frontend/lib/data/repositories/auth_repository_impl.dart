import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<User> login({required String email, required String password}) {
    return dataSource.login(email, password);
  }

  @override
  Future<void> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
  }) {
    return dataSource.register(
      namaLengkap: namaLengkap,
      nim: nim,
      prodi: prodi,
      fakultas: fakultas,
      email: email,
      password: password,
    );
  }

  @override
  Future<void> logout() async {
    // Hapus sesi/token jika backend menggunakan autentikasi sesi.
  }
}
