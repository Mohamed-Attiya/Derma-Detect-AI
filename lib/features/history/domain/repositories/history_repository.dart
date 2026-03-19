import 'package:dartz/dartz.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import '../entities/history_entity.dart';

abstract class HistoryRepository {
  Future<Either<Failure, List<HistoryEntity>>> getHistory(String userId);
  Future<Either<Failure, void>> saveHistory(HistoryEntity history);
  Future<Either<Failure, void>> deleteHistory(String id, String userId);
  Future<Either<Failure, void>> clearHistory(String userId);
}
