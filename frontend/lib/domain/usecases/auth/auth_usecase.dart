import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<UserEntity> call({required String email, required String password}) {
    return repository.login(email: email, password: password);
  }
}

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<UserEntity> call({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    return repository.register(
      namaLengkap: namaLengkap,
      nim: nim,
      prodi: prodi,
      fakultas: fakultas,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );
  }
}

class GetCurrentUserUseCase {
  final AuthRepository repository;
  GetCurrentUserUseCase(this.repository);

  Future<UserEntity?> call() {
    return repository.getCurrentUser();
  }
}

class LogoutUseCase {
  final AuthRepository repository;
  LogoutUseCase(this.repository);

  Future<void> call() {
    return repository.logout();
  }
}
