import 'package:dio/dio.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../models/user_model.dart';

class AuthResponseData {
  final String token;
  final UserModel user;

  const AuthResponseData({required this.token, required this.user});
}

class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource(this.apiClient);

  Future<AuthResponseData> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      return _parseAuthResponse(response.data);
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  Future<AuthResponseData> register({
    required String namaLengkap,
    String? nim,
    String? prodi,
    String? fakultas,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await apiClient.dio.post(
        '/auth/register',
        data: {
          'nama_lengkap': namaLengkap,
          'nim': nim,
          'prodi': prodi,
          'fakultas': fakultas,
          'email': email,
          'password': password,
          'confirm_password': confirmPassword,
        },
      );

      return _parseAuthResponse(response.data);
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  Future<UserModel> getMe() async {
    try {
      final response = await apiClient.dio.get('/auth/me');
      final raw = response.data;
      if (raw is! Map || raw['user'] is! Map) {
        throw const Failure('Format respons profil tidak valid.');
      }
      final userMap = Map<String, dynamic>.from(raw['user'] as Map);
      return UserModel.fromJson(userMap);
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  AuthResponseData _parseAuthResponse(dynamic raw) {
    if (raw is! Map || raw['token'] == null || raw['user'] is! Map) {
      throw const Failure('Format respons autentikasi tidak valid.');
    }
    final userMap = Map<String, dynamic>.from(raw['user'] as Map);
    return AuthResponseData(
      token: raw['token'].toString(),
      user: UserModel.fromJson(userMap),
    );
  }
}
