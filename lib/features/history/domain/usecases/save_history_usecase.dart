import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../entities/history_entity.dart';
import '../repositories/history_repository.dart';

@lazySingleton
class SaveHistoryUseCase implements UseCase<void, HistoryEntity> {
  final HistoryRepository repository;

  SaveHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(HistoryEntity params) async {
    return await repository.saveHistory(params);
  }
}
