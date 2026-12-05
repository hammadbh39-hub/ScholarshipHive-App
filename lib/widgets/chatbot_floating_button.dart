import 'package:flutter/material.dart';
import '../services/chatbot_services.dart';

class ChatbotFloatingButton extends StatefulWidget {
  const ChatbotFloatingButton({super.key});

  @override
  State<ChatbotFloatingButton> createState() =>
      _ChatbotFloatingButtonState();
}

class _ChatbotFloatingButtonState
    extends State<ChatbotFloatingButton> {
  final TextEditingController messageController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();

  final List<Map<String, String>> messages = [
    {
      'sender': 'bot',
      'message':
      'Hello! 👋 Welcome to ScholarshipHive.\nHow can I help you today?',
    },
  ];

  bool isOpen = false;
  bool isLoading = false;

  late final String sessionId = ChatbotService.generateSessionId();

  Future<void> sendMessage() async {
    final message = messageController.text.trim();

    if (message.isEmpty || isLoading) {
      return;
    }

    setState(() {
      messages.add({
        'sender': 'user',
        'message': message,
      });

      isLoading = true;
    });

    messageController.clear();

    _scrollToBottom();

    try {
      final reply = await ChatbotService.sendMessage(
        message: message,
        sessionId: sessionId,
      );

      if (!mounted) return;

      setState(() {
        messages.add({
          'sender': 'bot',
          'message': reply,
        });

        isLoading = false;
      });

      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        messages.add({
          'sender': 'bot',
          'message':
          'Sorry, something went wrong. Please try again.',
        });

        isLoading = false;
      });

      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;

      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // ============================================================
        // CHAT WINDOW
        // ============================================================

        if (isOpen)
          Container(
            width: 350,
            height: 500,
            margin: const EdgeInsets.only(
              bottom: 12,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF0D1326)
                  : Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 25,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
              border: Border.all(
                color: isDark
                    ? const Color(0xFF25304A)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            child: Column(
              children: [
                // ==================================================
                // HEADER
                // ==================================================

                Container(
                  height: 68,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF111A33)
                        : const Color(0xFF0B72B9),
                    borderRadius:
                    const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.smart_toy_rounded,
                          color: Color(0xFF0B72B9),
                          size: 24,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ScholarshipHive AI',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight:
                                FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Online • Ask me anything',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            isOpen = false;
                          });
                        },
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // MESSAGES
                // ==================================================

                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(14),
                    itemCount: messages.length,
                    itemBuilder: (
                        context,
                        index,
                        ) {
                      final item = messages[index];

                      final isUser =
                          item['sender'] == 'user';

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints:
                          const BoxConstraints(
                            maxWidth: 270,
                          ),
                          margin:
                          const EdgeInsets.only(
                            bottom: 10,
                          ),
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: isUser
                                ? (isDark
                                ? const Color(
                              0xFF00E5FF,
                            )
                                : const Color(
                              0xFF0B72B9,
                            ))
                                : (isDark
                                ? const Color(
                              0xFF17213D,
                            )
                                : const Color(
                              0xFFF1F5F9,
                            )),
                            borderRadius:
                            BorderRadius.circular(
                              16,
                            ),
                          ),
                          child: Text(
                            item['message'] ?? '',
                            style: TextStyle(
                              color: isUser
                                  ? (isDark
                                  ? const Color(
                                0xFF050816,
                              )
                                  : Colors.white)
                                  : (isDark
                                  ? Colors.white
                                  : const Color(
                                0xFF111827,
                              )),
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // ==================================================
                // LOADING
                // ==================================================

                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      bottom: 8,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child:
                        CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ),

                // ==================================================
                // INPUT AREA
                // ==================================================

                Container(
                  padding: const EdgeInsets.fromLTRB(
                    12,
                    8,
                    12,
                    12,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF0A1021)
                        : const Color(0xFFF8FAFC),
                    borderRadius:
                    const BorderRadius.vertical(
                      bottom: Radius.circular(22),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller:
                          messageController,
                          minLines: 1,
                          maxLines: 3,
                          textInputAction:
                          TextInputAction.send,
                          onSubmitted: (_) =>
                              sendMessage(),
                          decoration:
                          InputDecoration(
                            hintText:
                            'Type your message...',
                            filled: true,
                            fillColor: isDark
                                ? const Color(
                              0xFF111A33,
                            )
                                : Colors.white,
                            border:
                            OutlineInputBorder(
                              borderRadius:
                              BorderRadius.circular(
                                16,
                              ),
                              borderSide:
                              BorderSide.none,
                            ),
                            contentPadding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(
                            0xFF00E5FF,
                          )
                              : const Color(
                            0xFF0B72B9,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed:
                          isLoading
                              ? null
                              : sendMessage,
                          icon: Icon(
                            Icons.send_rounded,
                            color: isDark
                                ? const Color(
                              0xFF050816,
                            )
                                : Colors.white,
                            size: 21,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        // ============================================================
        // FLOATING CHAT BUTTON
        // ============================================================

        GestureDetector(
          onTap: () {
            setState(() {
              isOpen = !isOpen;
            });
          },
          child: AnimatedContainer(
            duration:
            const Duration(milliseconds: 250),
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? const Color(0xFF00E5FF)
                  : const Color(0xFF0B72B9),
              boxShadow: [
                BoxShadow(
                  color: (isDark
                      ? const Color(0xFF00E5FF)
                      : const Color(0xFF0B72B9))
                      .withValues(alpha: 0.35),
                  blurRadius: 18,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: Icon(
              isOpen
                  ? Icons.keyboard_arrow_down_rounded
                  : Icons.smart_toy_rounded,
              color: isDark
                  ? const Color(0xFF050816)
                  : Colors.white,
              size: 30,
            ),
          ),
        ),
      ],
    );
  }
}