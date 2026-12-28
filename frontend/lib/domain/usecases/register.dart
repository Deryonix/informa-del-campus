import '../repositories/auth_repository.dart';

class Register {
  final AuthRepository repository;

  Register(this.repository);

  Future<void> call({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
  }) {
    return repository.register(
      namaLengkap: namaLengkap,
      nim: nim,
      prodi: prodi,
      fakultas: fakultas,
      email: email,
      password: password,
    );
  }
}
