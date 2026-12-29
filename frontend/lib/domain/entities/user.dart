class User {
  final int idUser;
  final int idRole;
  final String namaLengkap;
  final String? nim;
  final String? prodi;
  final String? fakultas;
  final String email;
  final String namaRole;

  const User({
    required this.idUser,
    required this.idRole,
    required this.namaLengkap,
    this.nim,
    this.prodi,
    this.fakultas,
    required this.email,
    required this.namaRole,
  });
}
