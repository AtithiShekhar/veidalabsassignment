import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/chat_provider.dart';
import '../widgets/jiji_avatar.dart';
import '../widgets/chat_input.dart';
import '../widgets/jiji_response_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFA),
      body: SafeArea(
        child: Consumer<ChatProvider>(
          builder: (context, chatProvider, _) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        const JijiAvatar(),
                        const SizedBox(height: 24),
                        const ChatInput(),
                        const SizedBox(height: 16),
                        if (chatProvider.isLoading)
                          const Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(
                              color: Color(0xFF2DD4BF),
                            ),
                          ),
                        ...chatProvider.messages
                            .where((msg) => !msg.isUser)
                            .map((message) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: JijiResponseCard(message: message),
                                )),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
