import 'package:flutter/material.dart';
import 'package:perplexity_query_quest/services/chat_webservice.dart';
import 'package:perplexity_query_quest/theme/colors.dart';

class SourcesSection extends StatefulWidget {
   SourcesSection({super.key, required this.chatService});
  final ChatWebService chatService;

  @override
  State<SourcesSection> createState() => _SourcesSectionState();
}

class _SourcesSectionState extends State<SourcesSection> {
  List<Map<String, dynamic>> searchResults = [];
 @override
void initState() {
  super.initState();
  widget.chatService.connect();  // Ensure connection is established
  widget.chatService.searchResultStream.listen((data) {
     print("Received search results in SourcesSection: ${data['data']}");
    setState(() {
       searchResults.addAll(List<Map<String, dynamic>>.from(data['data']));
    });
  });
} 

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.source_outlined,
              color: Colors.white70,
            ),
            SizedBox(
              width: 8,
            ),
            Text(
              "sources",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
        SizedBox(
          height: 16,
        ),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: searchResults.map((res) {
            return Container(
              width: 170,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  Text(
                    res['title']??"No title",
                    style: TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Text(
                    res['url']?? "No sources",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}
