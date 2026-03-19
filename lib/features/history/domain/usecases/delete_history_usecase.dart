import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../repositories/history_repository.dart';

@lazySingleton
class DeleteHistoryUseCase {
  final HistoryRepository repository;

  DeleteHistoryUseCase(this.repository);

  Future<Either<Failure, void>> call(String id, String userId) async {
    return await repository.deleteHistory(id, userId);
  }
}
