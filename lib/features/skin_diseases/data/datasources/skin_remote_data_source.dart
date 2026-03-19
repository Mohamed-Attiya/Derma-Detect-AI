import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';
import '../models/disease_model.dart';
import 'package:skin_disease_detect/core/network/network_module.dart'; // Ensure Dio is available via DI

abstract class SkinRemoteDataSource {
  Future<DiseaseModel> predictDisease(File imageFile);
}

@LazySingleton(as: SkinRemoteDataSource)
class SkinRemoteDataSourceImpl implements SkinRemoteDataSource {
  final Dio dio;

  SkinRemoteDataSourceImpl(this.dio);

  @override
  Future<DiseaseModel> predictDisease(File imageFile) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imageFile.path),
      });

      final response = await dio.post(
        '/predict',
        data: formData,
      );

      if (response.statusCode == 200) {
        return DiseaseModel.fromJson(response.data);
      } else {
        throw ServerException('API Error: ${response.statusCode}');
      }
    } catch (e) {
       if (e is DioException) {
         throw ServerException(e.message ?? 'Network error');
       }
      throw ServerException('Network error: $e');
    }
  }
}