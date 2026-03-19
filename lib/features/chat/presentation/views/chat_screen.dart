import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:skin_disease_detect/core/di/injection.dart';
import 'package:skin_disease_detect/features/chat/domain/entities/message_entity.dart';
import 'package:skin_disease_detect/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:skin_disease_detect/features/chat/presentation/cubit/chat_state.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChatCubit>()..loadMessages(),
      child: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is ChatLoaded || (state is ChatLoading && state.messages.isNotEmpty)) {
            _scrollToBottom();
          }
          if (state is ChatError) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        builder: (context, state) {
          List<MessageEntity> messages = [];
          bool isLoading = false;

          if (state is ChatLoaded) {
            messages = state.messages;
          } else if (state is ChatLoading) {
            messages = state.messages;
            isLoading = true;
          } else if (state is ChatError) {
            messages = state.messages;
          }

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              elevation: 0.0,
              surfaceTintColor: Colors.white,
              backgroundColor: Colors.white,
              title: const Text(
                "Doctor Chat",
                style: TextStyle(color: Colors.black),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.black),
                  onPressed: () => context.read<ChatCubit>().clearMessages(),
                )
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: messages.length + (isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == messages.length && isLoading) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: TypingIndicator(),
                        );
                      }
                      final msg = messages[index];
                      return _buildMessageBubble(msg);
                    },
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            cursorColor: Colors.black,
                            controller: _controller,
                            decoration: InputDecoration(
                              hintText: "Type a message...",
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.blue),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.blue, width: 2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(color: Colors.blue),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            enabled: !isLoading,
                            onSubmitted: (value) {
                                if (!isLoading && value.trim().isNotEmpty) {
                                  context.read<ChatCubit>().sendMessage(value.trim());
                                  _controller.clear();
                                }
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        FloatingActionButton(
                          backgroundColor: Colors.white,
                          mini: true,
                          onPressed: isLoading
                              ? null
                              : () {
                                  final txt = _controller.text.trim();
                                  if (txt.isEmpty) return;
                                  _controller.clear();
                                  context.read<ChatCubit>().sendMessage(txt);
                                },
                          child: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.blue,
                                  ),
                                )
                              : const Icon(
                                  Icons.send,
                                  color: Colors.blue,
                                ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMessageBubble(MessageEntity msg) {
    final bool isUser = msg.isUser;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUser ? Colors.blueAccent : Colors.grey[200],
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    msg.text,
                    style: TextStyle(
                      color: isUser ? Colors.white : Colors.black87,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    DateFormat('hh:mm a').format(msg.timestamp),
                    style: TextStyle(
                      color: isUser ? Colors.white70 : Colors.black54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
