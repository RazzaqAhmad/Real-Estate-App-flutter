import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  // Replace with your Node.js server IP (use 10.0.2.2 for Android Emulator)
  final String baseUrl = "http://10.0.2.2:3000/api/v1";

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 5);
    _dio.options.receiveTimeout = const Duration(seconds: 3);

    // Interceptor for logging requests (Helpful for debugging 20 screens)
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  // Generic GET request (For Properties, Insights, etc.)
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Generic POST request (For Bookings, Invoices, Login)
  Future<Response> post(String path, dynamic data) async {
    try {
      return await _dio.post(path, data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timed out. Check your backend.";
      case DioExceptionType.badResponse:
        return "Server Error: ${error.response?.data['message'] ?? 'Something went wrong'}";
      default:
        return "Unexpected error occurred.";
    }
  }
}
