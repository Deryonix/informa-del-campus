import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class AuthLoginSubmitted extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterSubmitted extends AuthEvent {
  final String namaLengkap;
  final String? nim;
  final String? prodi;
  final String? fakultas;
  final String email;
  final String password;
  final String confirmPassword;

  const AuthRegisterSubmitted({
    required this.namaLengkap,
    this.nim,
    this.prodi,
    this.fakultas,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object?> get props => [
    namaLengkap,
    nim,
    prodi,
    fakultas,
    email,
    password,
    confirmPassword,
  ];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
