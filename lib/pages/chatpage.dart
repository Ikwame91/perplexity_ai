import 'package:flutter/material.dart';
import 'package:perplexity_query_quest/theme/colors.dart';
import 'package:perplexity_query_quest/widgets/answer_section.dart';
import 'package:perplexity_query_quest/widgets/sidebar.dart';
import 'package:perplexity_query_quest/widgets/sources_section.dart';

class Chatpage extends StatelessWidget {
  const Chatpage({super.key, required this.question});
  final String question;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SideBar(),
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
                      question,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 24),
                    //sources
                    SourcesSection(),
                    SizedBox(height: 24),

                    //answer section
                    AnswerSection()
                  ],
                ),
              ),
            ),
          ),
          Placeholder(
            strokeWidth: 0,
            color: AppColors.background,
          )
        ],
      ),
    );
  }
}
