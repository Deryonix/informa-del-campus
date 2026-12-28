import 'package:dio/dio.dart';

class Failure implements Exception {
  final String message;
  const Failure(this.message);

  factory Failure.fromDio(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return Failure(data['message'].toString());
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return const Failure('Koneksi ke server timeout.');
    }
    if (e.type == DioExceptionType.connectionError) {
      return const Failure('Tidak dapat terhubung ke server backend.');
    }
    return Failure(e.message ?? 'Terjadi kesalahan pada server.');
  }

  @override
  String toString() => message;
}
