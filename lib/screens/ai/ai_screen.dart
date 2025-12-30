import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tugas_cindy/provider/ai_provider.dart';

class AiScreen extends StatelessWidget {
  const AiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ChatScreen();
  }
}

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatState = ref.watch(aiProvider);
    final chatNotifier = ref.read(aiProvider.notifier);
    final TextEditingController controller = TextEditingController();

    // Menggunakan warna hijau yang sama dengan Dashboard
    const Color plantGreen = Color(0xFF2E7D32);
    const Color lightGreen = Color(0xFFE8F5E9);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              reverse: true,
              itemCount: chatState.messages.length,
              itemBuilder: (context, index) {
                final message = chatState.messages[chatState.messages.length - 1 - index];
                return ChatBubble(message: message, primaryColor: plantGreen);
              },
            ),
          ),
          
          if (chatState.isLoading) 
            const LinearProgressIndicator(color: plantGreen, backgroundColor: lightGreen),
          
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Tanya perawatan tanaman...',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        chatNotifier.sendMessage(value);
                        controller.clear();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  backgroundColor: plantGreen,
                  radius: 25,
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                    onPressed: chatState.isLoading
                        ? null
                        : () {
                            if (controller.text.isNotEmpty) {
                              chatNotifier.sendMessage(controller.text);
                              controller.clear();
                            }
                          },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final Color primaryColor;

  const ChatBubble({super.key, required this.message, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding: const EdgeInsets.all(14.0),
        margin: const EdgeInsets.symmetric(vertical: 6.0),
        decoration: BoxDecoration(
          // User: Hijau Gelap, AI: Abu-abu Lembut
          color: message.isUser ? primaryColor : Colors.grey[200],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(message.isUser ? 18 : 0),
            bottomRight: Radius.circular(message.isUser ? 0 : 18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : Colors.black87,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}