import 'package:flutter/material.dart';

import 'package:perplexity_query_quest/theme/colors.dart';

class SideBarButton extends StatelessWidget {
  const SideBarButton({
    super.key,
    required this.isCollapsed,
    required this.icon,
    required this.text,
  });
  final bool isCollapsed;
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment:
          isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Icon(
            icon,
            color: AppColors.whiteColor,
            size: 22,
          ),
        ),
        if (!isCollapsed)
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          )
      ],
    );
  }
}
