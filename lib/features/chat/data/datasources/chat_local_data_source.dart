import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/message_model.dart';

abstract class ChatLocalDataSource {
  Future<List<MessageModel>> getMessages();
  Future<void> saveMessage(MessageModel message);
  Future<void> clearMessages();
}

@LazySingleton(as: ChatLocalDataSource)
class ChatLocalDataSourceImpl implements ChatLocalDataSource {
  Box<MessageModel>? _box;

  Future<Box<MessageModel>> _getBox() async {
    if (_box == null || !_box!.isOpen) {
      _box = await Hive.openBox<MessageModel>('chat_messages');
    }
    return _box!;
  }

  @override
  Future<List<MessageModel>> getMessages() async {
    final box = await _getBox();
    return box.values.toList()..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  @override
  Future<void> saveMessage(MessageModel message) async {
    final box = await _getBox();
    await box.put(message.id, message);
  }

  @override
  Future<void> clearMessages() async {
    final box = await _getBox();
    await box.clear();
  }
}
