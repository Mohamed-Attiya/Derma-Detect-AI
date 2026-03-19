import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart';
import '../../../../core/network/remote/dio_helper.dart';
class ApiService
{
  static Future<Map<String, dynamic>> predictSkinDisease(File imageFile) async {
    String fileName = basename(imageFile.path);
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(
        imageFile.path,
        filename: fileName,
      ),
    });
    try
    {
      final response = await DioHelper.postData(
        url: "/predict",
        data: formData,
      );
      return response.data;
    } catch (e)
    {
      return {"error": e.toString()};
    }
  }
}