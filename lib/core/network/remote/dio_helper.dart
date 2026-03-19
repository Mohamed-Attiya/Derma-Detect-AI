import 'package:dio/dio.dart';
import 'package:skin_disease_detect/core/constants/app_constants.dart';
class DioHelper
{
  static late Dio dio;
  static void init()
  {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers:
        {
          'Content-Type': 'multipart/form-data',
          'Accept': 'application/json',
        },
      ),
    );
  }
  static Future<Response> postData({
    required String url,
    required FormData data,
    Map<String, dynamic>? query,
  }) async
  {
    try
    {
      return await dio.post(
        url,
        data: data,
        queryParameters: query,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => status! < 500,
        ),
      );
    } catch (error)
    {
      rethrow;
    }
  }
}