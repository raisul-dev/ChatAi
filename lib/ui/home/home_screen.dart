import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu,color: Colors.white,),
        title: const Text("ChatAI",style: TextStyle(
          color: Colors.white,
        ),),
        centerTitle: true,
        actions: const [Icon(Icons.more_vert,color: Colors.white,), SizedBox(width: 10)],
      ),
       body: Column(
         children: [
           Expanded(
               child: ListView(
                 padding: EdgeInsets.symmetric(horizontal: 16,vertical: 20),
                 children: [
                   ChatBubble(
                     message: "who are you?",
                     isSender: true,
                   ),
                   ChatBubble(
                     message: "I am ChatGPT, a conversational AI language model developed by OpenAI...",
                     isSender: false,
                   ),
                   ChatBubble(
                     message: "how are you?",
                     isSender: true,
                   ),
                   ChatBubble(
                     message: "As an AI language model, I don't have feelings or emotions...",
                     isSender: false,
                   ),
                 ],
               )
           ),
           const ChatInputField(),
         ],
       ),

    );
  }
}
class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;

  const ChatBubble({super.key, required this.message, required this.isSender});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
        decoration: BoxDecoration(
          color: isSender ? const Color(0xFF2C2C2C) : const Color(0xFFD32F2F), // Dark for user, Red for AI
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isSender ? 16 : 0),
            bottomRight: Radius.circular(isSender ? 0 : 16),
          ),
        ),
        child: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }
}

class ChatInputField extends StatelessWidget {
  const ChatInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF252525),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "write your question to ai chatbot here",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.mic, color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            backgroundColor: Color(0xFFD32F2F),
            radius: 25,
            child: Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }
  }
