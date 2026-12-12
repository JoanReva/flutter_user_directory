import 'package:dio/dio.dart';

import '../models/user.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);

  @override
  String toString() => message;
}

abstract class UserRepository {
  Future<List<User>> getUsers();
}

class DioUserRepository implements UserRepository {
  final Dio _dio;

  DioUserRepository({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://jsonplaceholder.typicode.com',
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );

  @override
  Future<List<User>> getUsers() async {
    try {
      final response = await _dio.get('/users');
      final list = response.data as List;
      return list
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException(_mapError(e));
    } catch (_) {
      throw ApiException('No se pudieron cargar los usuarios.');
    }
  }

  String _mapError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Sin conexión a internet o tiempo de espera agotado.';
    }
    if (e.response != null) {
      return 'Error del servidor (${e.response?.statusCode}).';
    }
    return 'No se pudo conectar con el servidor.';
  }
}
