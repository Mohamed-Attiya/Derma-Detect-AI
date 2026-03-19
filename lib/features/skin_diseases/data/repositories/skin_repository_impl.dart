import 'package:skin_disease_detect/core/constants/disease_data.dart';

@LazySingleton(as: SkinRepository)
class SkinRepositoryImpl implements SkinRepository {
  final SkinRemoteDataSource remoteDataSource;

  SkinRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, DiseaseEntity>> predictDisease(File imageFile) async {
    try {
      final model = await remoteDataSource.predictDisease(imageFile);
      
      // Map additional data
      final details = DiseaseData.diseases[model.name];
      final enrichedEntity = DiseaseEntity(
        name: model.name,
        confidence: model.confidence,
        description: details?['description'] ?? model.description ?? 'Skin condition requiring professional medical evaluation',
        treatment: details?['advice'] ?? model.treatment ?? 'Please consult a dermatologist.',
      );

      return Right(enrichedEntity);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
