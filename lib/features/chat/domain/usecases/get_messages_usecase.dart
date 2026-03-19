import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

@lazySingleton
class GetMessagesUseCase implements UseCase<List<MessageEntity>, NoParams> {
  final ChatRepository repository;

  GetMessagesUseCase(this.repository);

  @override
  Future<Either<Failure, List<MessageEntity>>> call(NoParams params) async {
    return await repository.getMessages();
  }
}
