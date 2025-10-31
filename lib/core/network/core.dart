
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class CurlLoggerInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final method = options.method.toUpperCase();
    final url = options.uri.toString();
    final headers = options.headers;
    final data = options.data;

    final curl = StringBuffer();
    curl.write('curl -X $method');

    headers.forEach((key, value) {
      curl.write(" -H '$key: $value'");
    });

    if (data != null && data.toString().isNotEmpty) {
      if (data is Map || data is FormData) {
        try {
          final encoded = json.encode(data);
          curl.write(" -d '$encoded'");
        } catch (_) {
          curl.write(" -d '${data.toString()}'");
        }
      } else {
        curl.write(" -d '${data.toString()}'");
      }
    }

    curl.write(' "$url"');

    debugPrint('📦 cURL:\n$curl');

    // Continue with the request
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    String bodyOutput;

    try {
      bodyOutput = const JsonEncoder.withIndent('  ').convert(response.data);
    } catch (_) {
      // Fallback to plain string
      bodyOutput = response.data.toString();
    }

    // Truncate if too long
    final truncated = bodyOutput.length > 300
        ? '${bodyOutput.substring(0, 300)}...'
        : bodyOutput;

    debugPrint(
        'Request ${response.requestOptions.method}:\n${response.realUri}\nResponse Body (JSON, max 300 chars):\n$truncated');

    super.onResponse(response, handler);
  }
}


class RequestParams {
  final String domain;
  final String path;
  final Map<String, dynamic>? params;
  final Map<String, dynamic>? body;
  final FormData? formData;

  const RequestParams({
    required this.domain,
    required this.path,
    this.params,
    this.body,
    this.formData,
  });

  void setUpDio(Dio dio) {
    if (formData != null) {
      dio.options.headers['Content-Type'] = 'multipart/form-data';
    } else {
      dio.options.headers['Content-Type'] = 'application/json';
    }
  }

  RequestParams copyWith({
    String? domain,
    String? path,
    Map<String, dynamic>? params,
    Map<String, dynamic>? body,
    FormData? formData,
  }) {
    return RequestParams(
      domain: domain ?? this.domain,
      path: path ?? this.path,
      params: params ?? this.params,
      body: body ?? this.body,
      formData: formData ?? this.formData,
    );
  }
}