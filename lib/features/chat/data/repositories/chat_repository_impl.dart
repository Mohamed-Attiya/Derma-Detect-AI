import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/failures.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';
import 'package:skin_disease_detect/features/chat/data/datasources/chat_local_data_source.dart';
import 'package:skin_disease_detect/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:skin_disease_detect/features/chat/data/models/message_model.dart';
import 'package:skin_disease_detect/features/chat/domain/entities/message_entity.dart';
import 'package:skin_disease_detect/features/chat/domain/repositories/chat_repository.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;
  final ChatLocalDataSource localDataSource;

  ChatRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<Either<Failure, List<MessageEntity>>> getMessages() async {
    try {
      final messages = await localDataSource.getMessages();
      return Right(messages);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MessageEntity>> sendMessage(String text) async {
    try {
      // 1. Create User Message
      final userMessage = MessageModel(
        id: const Uuid().v4(),
        text: text,
        isUser: true,
        timestamp: DateTime.now(),
      );
      // 2. Save User Message Locally
      await localDataSource.saveMessage(userMessage);

      // 3. Send to API and get response
      final responseText = await remoteDataSource.sendMessage(text);

      // 4. Create Bot Message
      final botMessage = MessageModel(
        id: const Uuid().v4(),
        text: responseText,
        isUser: false,
        timestamp: DateTime.now(),
      );

      // 5. Save Bot Message Locally
      await localDataSource.saveMessage(botMessage);

      return Right(botMessage);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearMessages() async {
    try {
      await localDataSource.clearMessages();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
