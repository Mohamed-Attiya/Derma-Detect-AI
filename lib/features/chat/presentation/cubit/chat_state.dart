import 'package:equatable/equatable.dart';
import 'package:skin_disease_detect/features/chat/domain/entities/message_entity.dart';

abstract class ChatState extends Equatable {
  const ChatState();
  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {
  final List<MessageEntity> messages; // Keep messages visible while loading response
  const ChatLoading(this.messages);
  @override
  List<Object?> get props => [messages];
}

class ChatLoaded extends ChatState {
  final List<MessageEntity> messages;
  const ChatLoaded(this.messages);
  @override
  List<Object?> get props => [messages];
}

class ChatError extends ChatState {
  final String error;
  final List<MessageEntity> messages; // Keep messages visible on error
  const ChatError(this.error, this.messages);
  @override
  List<Object?> get props => [error, messages];
}
