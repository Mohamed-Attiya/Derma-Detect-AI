import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../entities/history_entity.dart';
import '../repositories/history_repository.dart';

@lazySingleton
class GetHistoryUseCase implements UseCase<List<HistoryEntity>, String> {
  final HistoryRepository repository;

  GetHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, List<HistoryEntity>>> call(String params) async {
    return await repository.getHistory(params);
  }
}
