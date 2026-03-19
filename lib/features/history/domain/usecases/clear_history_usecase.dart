import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../repositories/history_repository.dart';

@lazySingleton
class ClearHistoryUseCase implements UseCase<void, String> {
  final HistoryRepository repository;

  ClearHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.clearHistory(params);
  }
}
