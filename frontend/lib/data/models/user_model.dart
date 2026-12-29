import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.idUser,
    required super.idRole,
    required super.namaLengkap,
    super.nim,
    super.prodi,
    super.fakultas,
    required super.email,
    required super.namaRole,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      idUser: int.parse(json['id_user'].toString()),
      idRole: int.parse(json['id_role'].toString()),
      namaLengkap: json['nama_lengkap'].toString(),
      nim: json['nim']?.toString(),
      prodi: json['prodi']?.toString(),
      fakultas: json['fakultas']?.toString(),
      email: json['email'].toString(),
      namaRole: (json['nama_role'] ?? json['role'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_user': idUser,
      'id_role': idRole,
      'nama_lengkap': namaLengkap,
      'nim': nim,
      'prodi': prodi,
      'fakultas': fakultas,
      'email': email,
      'nama_role': namaRole,
    };
  }
}
