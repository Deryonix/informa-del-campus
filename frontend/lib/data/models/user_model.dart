import '../../domain/entities/user.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.idUser,
    required super.idRole,
    required super.namaRole,
    required super.namaLengkap,
    super.nim,
    super.prodi,
    super.fakultas,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      idUser: (json['id_user'] as num).toInt(),
      idRole: (json['id_role'] as num).toInt(),
      namaRole: json['nama_role']?.toString() ?? 'Mahasiswa',
      namaLengkap: json['nama_lengkap']?.toString() ?? '',
      nim: json['nim']?.toString(),
      prodi: json['prodi']?.toString(),
      fakultas: json['fakultas']?.toString(),
      email: json['email']?.toString() ?? '',
    );
  }
}
