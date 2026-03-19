import 'package:dartz/dartz.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, List<MessageEntity>>> getMessages();
  Future<Either<Failure, MessageEntity>> sendMessage(String text);
  Future<Either<Failure, void>> clearMessages();
}
