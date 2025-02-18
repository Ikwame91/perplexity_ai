import 'package:flutter/material.dart';
import 'package:perplexity_query_quest/services/chat_webservice.dart';
import 'package:perplexity_query_quest/widgets/footer_text.dart';
import 'package:perplexity_query_quest/widgets/search_section.dart';
import 'package:perplexity_query_quest/widgets/sidebar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String fullResponse = "";
  @override
  void initState() {
    super.initState();
    ChatWebService().connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Row(
      children: [
        //side navbar
        const SideBar(),
        //using the expanded widget within the row allows the row to take the entire screen row
        Expanded(
          child: Column(
            children: [
              //search section
              const Expanded(
                child: SearchSection(),
              ),
              // StreamBuilder(stream: ChatWebService().contentStream, builder: (context, snapshot) {
              //   if (snapshot.connectionState == ConnectionState.waiting){
              //     return const Center(child: CircularProgressIndicator());

              //   }
              //   fullResponse += snapshot.data?['data']??"";
              //   return Text(fullResponse );

              // },),

              //footer
              Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: const Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      FooterText(
                        text: "Pro",
                      ),
                      FooterText(
                        text: "Enterprise",
                      ),
                      FooterText(
                        text: "Story ",
                      ),
                      FooterText(
                        text: "Blog",
                      ),
                      FooterText(
                        text: "Careers",
                      ),
                      FooterText(
                        text: "English (English)",
                      ),
                    ],
                  )),
            ],
          ),
        )
      ],
    ));
  }
}
