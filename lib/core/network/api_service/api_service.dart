import 'package:clean_arch_test/core/network/api_service/api_constants.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options.baseUrl = ApiConstants.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
  }

  Future<Map<String, dynamic>> fetch(
    String endPoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final rsponse = await _dio.get(endPoint, queryParameters: queryParameters);
    return rsponse.data;
  }

  Future<Map<String, dynamic>> post(String endPoint, {Map<String, dynamic>? data}) async {
    final rsponse = await _dio.post(endPoint, data: data);
    return rsponse.data;
  }

  Future<Map<String, dynamic>> put(String endPoint, {Map<String, dynamic>? data}) async {
    final response = await _dio.put(endPoint, data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> delete(
    String endPoint, {
    Map<String, dynamic>? data,
  }) async {
    final response = await _dio.delete(endPoint, data: data);
    return response.data;
  }
}
