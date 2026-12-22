import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/login.dart';
import '../../../domain/usecases/register.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Login loginUseCase;
  final Register registerUseCase;

  AuthBloc({required this.loginUseCase, required this.registerUseCase})
    : super(AuthInitial()) {
    on<LoginRequested>(_onLogin);
    on<RegisterRequested>(_onRegister);
  }

  Future<void> _onLogin(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final user = await loginUseCase(
        email: event.email,
        password: event.password,
      );

      if (user.namaRole.toLowerCase() != event.role.toLowerCase()) {
        throw Exception('Akun bukan pengguna ${event.role}.');
      }

      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> _onRegister(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await registerUseCase(
        namaLengkap: event.namaLengkap,
        nim: event.nim,
        prodi: event.prodi,
        fakultas: event.fakultas,
        email: event.email,
        password: event.password,
      );

      emit(RegisterSuccess());
    } catch (e) {
      emit(AuthError(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
