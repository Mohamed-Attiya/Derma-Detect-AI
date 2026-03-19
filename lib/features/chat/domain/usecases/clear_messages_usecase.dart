import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../repositories/chat_repository.dart';

@lazySingleton
class ClearMessagesUseCase implements UseCase<void, NoParams> {
  final ChatRepository repository;

  ClearMessagesUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.clearMessages();
  }
}
