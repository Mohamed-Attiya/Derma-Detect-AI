import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';
import 'package:skin_disease_detect/core/network/network_info.dart'; // Create this or use existing check
import 'package:skin_disease_detect/features/history/data/datasources/history_local_data_source.dart';
import 'package:skin_disease_detect/features/history/data/datasources/history_remote_data_source.dart';
import 'package:skin_disease_detect/features/history/data/models/history_model.dart';
import 'package:skin_disease_detect/features/history/domain/entities/history_entity.dart';
import 'package:skin_disease_detect/features/history/domain/repositories/history_repository.dart';

@LazySingleton(as: HistoryRepository)
class HistoryRepositoryImpl implements HistoryRepository {
  final HistoryRemoteDataSource remoteDataSource;
  final HistoryLocalDataSource localDataSource;
  // final NetworkInfo networkInfo; // ideally check connectivity

  HistoryRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<Either<Failure, List<HistoryEntity>>> getHistory(String userId) async {
    try {
      // Try local first for speed
      final localHistory = await localDataSource.getHistory(userId);
      
      try {
        // Try remote to sync
        final remoteHistory = await remoteDataSource.getHistory(userId);
        // access local data source to cache history
        // Casting logic if necessary, or assuming simple cache
        await localDataSource.cacheHistory(remoteHistory);
         return Right(remoteHistory);
      } catch (e) {
        // If remote fails, return local if available
        if (localHistory.isNotEmpty) {
           return Right(localHistory);
        }
        return Left(ServerFailure("Failed to fetch history and no local data"));
      }
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveHistory(HistoryEntity history) async {
    final model = HistoryModel(
      id: history.id,
      diseaseName: history.diseaseName,
      confidence: history.confidence,
      imagePath: history.imagePath,
      createdAt: history.createdAt,
      userId: history.userId,
    );
    try {
      await localDataSource.saveHistory(model); // Optimistic
      await remoteDataSource.saveHistory(model);
      return const Right(null);
    } catch (e) {
       // logic: if local succeeds but remote fails, we might want to queue it. 
       // For now, return Left but maybe local is enough?
       // If local succeeded, we can treat as success with warning? 
       // Standard: return Left if remote fails.
       return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteHistory(String id, String userId) async {
    try {
      await localDataSource.deleteHistory(id);
      await remoteDataSource.deleteHistory(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearHistory(String userId) async {
    try {
      await localDataSource.clearHistory(userId);
      await remoteDataSource.clearHistory(userId);
      return const Right(null);
    } catch (e) {
       return Left(ServerFailure(e.toString()));
    }
  }
}
