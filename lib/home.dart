import 'package:dialogflow_flutter/googleAuth.dart';
import 'package:dialogflow_flutter/language.dart';
import 'package:flutter/material.dart';
import 'package:dialogflow_flutter/dialogflowFlutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  ScrollController _scrollcontroller = ScrollController();
  final supabase = Supabase.instance.client;

  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;

    setState(() {
      _messages.add({"user": text});
    });

    _controller.clear();
    _scrollToBottom();
    addUserEntry(text);
    AuthGoogle authGoogle = await AuthGoogle(
      fileJson: "assets/chatbot2.json",
    ).build();
    DialogFlow dialogflow = DialogFlow(
      authGoogle: authGoogle,
      language: Language.english,
    );

    AIResponse response = await dialogflow.detectIntent(text);

    setState(() {
      _messages.add({
        "bot": response.getMessage() ?? "Sorry, I didn’t get that.",
      });
    });
  }

  void _scrollToBottom() {
    if (_scrollcontroller.hasClients) {
      _scrollcontroller.animateTo(
        _scrollcontroller.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }
  Future<void> addUserEntry(String text) async {
    try {
      print('🔵 Attempting to insert: $text');
      final response = await supabase
          .from('user_entry')
          .insert({'entry_text': text})
          .select();
      print('✅ Insert successful: $response');
    } catch(e) {
      print('❌ Error inserting user entry: $e');
      print('Error details: ${e.toString()}');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
          title: Text("Chat bot"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollcontroller,
              itemCount: _messages.length + 1,

              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 50),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.black26,
                                ),
                                height: 60,
                                width: 200,
                                child: Center(child: Text("View order")),
                              ),
                              onTap: () {
                                sendMessage("view order");
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            child: Container(
                              height: 60,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.black26,
                              ),
                              child: Center(child: Text("Product details")),
                            ),
                            onTap: () {
                              sendMessage("Product details");
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const SizedBox(width: 60),
                          GestureDetector(
                            child: Container(
                              height: 60,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.black26,
                              ),
                              child: Center(child: Text("Contact us")),
                            ),
                            onTap: () {
                              final String s = "contact number";
                              sendMessage(s);
                            },
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            child: Container(
                              height: 60,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.black26,
                              ),
                              child: Center(child: Text("About us")),
                            ),
                            onTap: () {
                              final String s = "About us";
                              sendMessage(s);
                            },
                          ),
                          const SizedBox(width: 20),
                        ],
                      ),
                    ],
                  );
                }

                final msg = _messages[index - 1];
                return Align(
                  alignment: msg.containsKey("user")
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: msg.containsKey("user")
                            ? Colors.blueGrey
                            : Colors.black26,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(msg.values.first),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Center(
            child: Container(
              height: 50,
              width: 400,
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Type here..",
                  hintStyle: TextStyle(color: Colors.black),
                  suffix: IconButton(
                    onPressed: () {
                      sendMessage(_controller.text);
                    },
                    icon: Icon(Icons.send_sharp),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
