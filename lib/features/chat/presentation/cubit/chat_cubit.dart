import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/usecases/usecase.dart';
import 'package:skin_disease_detect/features/chat/domain/entities/message_entity.dart';
import 'package:skin_disease_detect/features/chat/domain/usecases/clear_messages_usecase.dart';
import 'package:skin_disease_detect/features/chat/domain/usecases/get_messages_usecase.dart';
import 'package:skin_disease_detect/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:skin_disease_detect/features/chat/presentation/cubit/chat_state.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {
  final GetMessagesUseCase getMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final ClearMessagesUseCase clearMessagesUseCase;

  ChatCubit({
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
    required this.clearMessagesUseCase,
  }) : super(ChatInitial());

  Future<void> loadMessages() async {
    emit(const ChatLoading([]));
    final result = await getMessagesUseCase(NoParams());
    result.fold(
      (failure) => emit(ChatError(failure.message, const [])),
      (messages) => emit(ChatLoaded(messages)),
    );
  }

  Future<void> sendMessage(String text) async {
    final currentMessages = state is ChatLoaded 
        ? (state as ChatLoaded).messages 
        : (state is ChatLoading ? (state as ChatLoading).messages : <MessageEntity>[]);
    
    // Optimistic update handled by repository/usecase mostly, but here we want to show loading state
    // Actually repository saves user message first. 
    // Ideally we should refresh messages or append locally.
    // Let's rely on repository returning list or just refresh for now.
    // Or better: Append user message manually for UI, then call usecase.
    
    // For simplicity: Emit loading with current messages
    emit(ChatLoading(currentMessages));

    final result = await sendMessageUseCase(text);
    
    result.fold(
      (failure) => emit(ChatError(failure.message, currentMessages)),
      (botMessage) async {
        // Reload messages to get complete list including user and bot message
        // Or append manually if we had the user message object.
        // Repository saves both. So refreshing is safer to ensure sync.
        final refreshResult = await getMessagesUseCase(NoParams());
        refreshResult.fold(
            (l) => emit(ChatError(l.message, currentMessages)),
            (r) => emit(ChatLoaded(r))
        );
      },
    );
  }

  Future<void> clearMessages() async {
    final result = await clearMessagesUseCase(NoParams());
    result.fold(
      (failure) => emit(ChatError(failure.message, const [])),
      (_) => emit(const ChatLoaded([])),
    );
  }
}
