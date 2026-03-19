import 'dart:io';
import '../../data/datasources/skin_remote_data_source.dart';
import '../../domain/repositories/skin_repository.dart';
class SkinRepositoryImpl implements SkinRepository
{
  final SkinRemoteDataSource remoteDataSource;
  SkinRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Map<String, dynamic>> predictSkinDisease(File imageFile) async
  {
    try
    {
      return await remoteDataSource.predictDisease(imageFile);
    } catch (e)
    {
      rethrow;
    }
  }
}