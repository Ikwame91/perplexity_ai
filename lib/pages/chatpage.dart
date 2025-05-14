import 'package:flutter/material.dart';
import 'package:perplexity_query_quest/services/chat_webservice.dart';
import 'package:perplexity_query_quest/theme/colors.dart';
import 'package:perplexity_query_quest/widgets/answer_section.dart';
import 'package:perplexity_query_quest/widgets/sidebar.dart';
import 'package:perplexity_query_quest/widgets/sources_section.dart';

class Chatpage extends StatefulWidget {
  const Chatpage({super.key, required this.question});
  final String question;

  @override
  State<Chatpage> createState() => _ChatpageState();
}

class _ChatpageState extends State<Chatpage> {
  final chatWebService = ChatWebService();
  @override
  void initState() {
    super.initState();
    chatWebService.connect();
    chatWebService.chat(widget.question);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const SideBar(),
          const SizedBox(
            width: 100,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.question,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    //sources
                    SourcesSection(chatService: chatWebService),
                    const SizedBox(height: 24),

                    //answer section
                    AnswerSection(
                      chatService: chatWebService,
                    )
                  ],
                ),
              ),
            ),
          ),
          const Placeholder(
            strokeWidth: 0,
            color: AppColors.background,
          )
        ],
      ),
    );
  }
}
