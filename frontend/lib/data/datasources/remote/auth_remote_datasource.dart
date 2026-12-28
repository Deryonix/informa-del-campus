import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/constants/api_constants.dart';
import '../../models/user_model.dart';

class AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSource(this.client);

  // LOGIN
  Future<UserModel> login(String email, String password) async {
    final response = await client.post(
      Uri.parse(ApiConstants.login),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return UserModel.fromJson(data['user']);
    }

    throw Exception(data['message'] ?? 'Login gagal.');
  }

  // REGISTRASI
  Future<void> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
  }) async {
    final response = await client.post(
      Uri.parse(ApiConstants.register),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'nama_lengkap': namaLengkap,
        'nim': nim,
        'prodi': prodi,
        'fakultas': fakultas,
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(data['message'] ?? 'Registrasi gagal.');
    }
  }
}
