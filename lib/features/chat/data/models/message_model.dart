import 'package:hive/hive.dart';
import 'package:skin_disease_detect/features/chat/domain/entities/message_entity.dart';

part 'message_model.g.dart';

@HiveType(typeId: 1) // Changed from 0 to 1 to avoid conflict with HistoryModel
class MessageModel extends MessageEntity {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String text;
  @HiveField(2)
  final bool isUser;
  @HiveField(3)
  final DateTime timestamp;

  const MessageModel({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
  }) : super(
          id: id,
          text: text,
          isUser: isUser,
          timestamp: timestamp,
        );

  factory MessageModel.fromEntity(MessageEntity entity) {
    return MessageModel(
      id: entity.id,
      text: entity.text,
      isUser: entity.isUser,
      timestamp: entity.timestamp,
    );
  }
}
