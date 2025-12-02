import 'package:dio/dio.dart';
import '../config/app_config.dart';
import '../errors/failures.dart';

/// Client HTTP configuré avec Dio
/// Inclut les intercepteurs pour l'authentification, le logging et la gestion d'erreurs
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: AppConfig.connectionTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Accept-Language': AppConfig.acceptLanguage,
          'Authorization': 'Bearer ${AppConfig.apiToken}',
        },
      ),
    );

    _dio.interceptors.addAll([
      _LoggingInterceptor(),
      _ErrorInterceptor(),
    ]);
  }

  Dio get dio => _dio;

  /// GET request avec userId dynamique
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required int userId,
    Options? options,
  }) async {
    final mergedOptions = (options ?? Options()).copyWith(
      headers: {
        ...?options?.headers,
        'X-User-Id': userId.toString(),
      },
    );

    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: mergedOptions,
    );
  }
}

/// Intercepteur pour le logging des requêtes/réponses
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🌐 REQUEST[${options.method}] => PATH: ${options.path}');
    print('   Headers: ${options.headers}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    print('   Message: ${err.message}');
    handler.next(err);
  }
}

/// Intercepteur pour transformer les erreurs Dio en exceptions personnalisées
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        throw const NetworkException(
          message: 'Connection timeout. Please check your internet connection.',
        );

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        switch (statusCode) {
          case 401:
          case 403:
            throw ServerException(
              message: 'Authentication error',
              statusCode: statusCode,
            );
          case 404:
            throw ServerException(
              message: 'Resource not found',
              statusCode: statusCode,
            );
          case 500:
          case 502:
          case 503:
            throw ServerException(
              message: 'Server error',
              statusCode: statusCode,
            );
          default:
            throw ServerException(
              message: err.message ?? 'Unknown error',
              statusCode: statusCode,
            );
        }

      case DioExceptionType.cancel:
        throw const ServerException(message: 'Request cancelled');

      default:
        throw ServerException(
          message: err.message ?? 'Unknown error occurred',
        );
    }
  }
}