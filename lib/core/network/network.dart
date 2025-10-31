import 'package:dio/dio.dart';
import 'package:xsmb_app/core/network/core.dart';

class Network {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: {'Accept': '*/*'},
    ),
  )..interceptors.addAll([CurlLoggerInterceptor()]);

  String _buildPath(String domain, String path) {
    return 'https://$domain$path';
  }

  Future<Map> _handleAction(
    Future<Response> Function() action,
    RequestParams params,
  ) async {
    try {
      params.setUpDio(_dio);
      
      final response = await action();
      return response.data;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      if (statusCode == null) {
        throw e.message ?? e.error ?? e.type;
      }

      throw e.message ?? '';
    } catch (e) {
      rethrow;
    }
  }

  Future<Map> get(RequestParams params) => _handleAction(
    () => _dio.get(
      _buildPath(params.domain, params.path),
      queryParameters: params.params,
    ),
    params,
  );

  Future<Map> post(RequestParams params) => _handleAction(
    () => _dio.post(
      _buildPath(params.domain, params.path),
      queryParameters: params.params,
      data: params.formData ?? params.body,
    ),
    params,
  );

  Future<Map> put(RequestParams params) => _handleAction(
    () => _dio.put(
      _buildPath(params.domain, params.path),
      queryParameters: params.params,
      data: params.formData ?? params.body,
    ),
    params,
  );

  Future<Map> del(RequestParams params) => _handleAction(
    () => _dio.delete(
      _buildPath(params.domain, params.path),
      queryParameters: params.params,
      data: params.formData ?? params.body,
    ),
    params,
  );

  void setHeader(String key, String value) {
    _dio.options.headers[key] = value;
  }
}
