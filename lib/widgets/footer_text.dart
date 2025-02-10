import 'package:flutter/material.dart';
import 'package:perplexity_query_quest/theme/colors.dart';

class FooterText extends StatelessWidget {
  final String text;
  const FooterText({
    super.key, required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.footerGrey,
        ),
      ),
    );
  }
}
