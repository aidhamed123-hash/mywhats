import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppApp());
}

class WhatsAppApp extends StatelessWidget {
  const WhatsAppApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController =
  TextEditingController();

  final List<Map<String, dynamic>> messages = [
    {'text': 'Hello !', 'isMe': true},
    {'text': 'Hello !', 'isMe': false},
    {
      'text':
      'Hey! Have you ever thought about how random moments can become the best memories? It is like the universe loves to surprise us when we least expect it!',
      'isMe': true,
    },
    {
      'text': 'What a Great Moment! I am happy!',
      'isMe': false,
    },
  ];

  void sendMessage() {
    String text = messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'text': text,
        'isMe': false,
      });
    });

    messageController.clear();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),

      appBar: AppBar(
        backgroundColor: const Color(0xFF168C4B),
        elevation: 0,

        leading: const Icon(
          Icons.arrow_back,
          color: Colors.white,
        ),

        title: Row(
          children: [
            const CircleAvatar(
              radius: 19,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: Color(0xFF168C4B),
              ),
            ),

            const SizedBox(width: 10),

            const Text(
              'John Safwat',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call, color: Colors.white),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.videocam, color: Colors.white),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/chat_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),

              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,

                itemBuilder: (context, index) {
                  bool isMe = messages[index]['isMe'];

                  return Align(
                    alignment: isMe
                        ? Alignment.centerLeft
                        : Alignment.centerRight,

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),

                      constraints: BoxConstraints(
                        maxWidth:
                        MediaQuery.of(context).size.width * 0.75,
                      ),

                      decoration: BoxDecoration(
                        color: isMe
                            ? const Color(0xFF168C4B)
                            : const Color(0xFF232D36),

                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(isMe ? 0 : 16),
                          bottomRight: Radius.circular(isMe ? 16 : 0),
                        ),
                      ),

                      child: Text(
                        messages[index]['text'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Container(
            color: const Color(0xFF181818),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),

            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF168C4B),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                          ),
                        ),

                        Expanded(
                          child: TextField(
                            controller: messageController,

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),

                            decoration: const InputDecoration(
                              hintText: 'Type a Message...',
                              hintStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                              border: InputBorder.none,
                            ),

                            onSubmitted: (_) => sendMessage(),
                          ),
                        ),

                        IconButton(
                          onPressed: sendMessage,
                          icon: const Icon(
                            Icons.send,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                CircleAvatar(
                  radius: 27,
                  backgroundColor: const Color(0xFF168C4B),

                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.mic,
                      color: Colors.white,
                    ),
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