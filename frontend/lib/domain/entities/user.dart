import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int idUser;
  final int idRole;
  final String namaRole;
  final String namaLengkap;
  final String? nim;
  final String? prodi;
  final String? fakultas;
  final String email;

  const UserEntity({
    required this.idUser,
    required this.idRole,
    required this.namaRole,
    required this.namaLengkap,
    this.nim,
    this.prodi,
    this.fakultas,
    required this.email,
  });

  bool get isAdmin => namaRole.toLowerCase() == 'admin';

  @override
  List<Object?> get props => [
    idUser,
    idRole,
    namaRole,
    namaLengkap,
    nim,
    prodi,
    fakultas,
    email,
  ];
}
