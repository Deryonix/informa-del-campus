
import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  final String role;

  const LoginRequested({
    required this.email,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, role];
}

class RegisterRequested extends AuthEvent {
  final String namaLengkap;
  final String? nim;
  final String? prodi;
  final String? fakultas;
  final String email;
  final String password;

  const RegisterRequested({
    required this.namaLengkap,
    this.nim,
    this.prodi,
    this.fakultas,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [
    namaLengkap,
    nim,
    prodi,
    fakultas,
    email,
    password,
  ];
}

class LogoutRequested extends AuthEvent {}
