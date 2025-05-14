import 'dart:async';
import 'dart:convert';

import 'package:web_socket_client/web_socket_client.dart';

//conver class to a singleton
class ChatWebService {
  //singleton instance
  //only one object of this chat webservice class can be created
  static final _instance = ChatWebService._internal();
  WebSocket? _socket;
  // private constructor
  factory ChatWebService() => _instance;

  ChatWebService._internal();
  // Stream controllers to handle the data from the server and update the UI
  final _searchResultController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _contentController = StreamController<Map<String, dynamic>>.broadcast();

// Getters for the streams to be used in the UI to listen to the data from the server and update the UI accordingly
  Stream<Map<String, dynamic>> get searchResultStream =>
      _searchResultController.stream;
  Stream<Map<String, dynamic>> get contentStream => _contentController.stream;

  void connect() {
    _socket = WebSocket(Uri.parse("ws://localhost:8000/ws/chat"));
    _socket!.connection.listen((state) {
      print("Connection state: $state");
    }, onError: (error) {
      print("WebSocket error: $error");
    });

    _socket!.messages.listen((message) {
      print("Received message: $message");
      final data = json.decode(message);
      if (data['type'] == 'search_result') {
        _searchResultController.add(data);
      } else if (data['type'] == 'content') {
        _contentController.add(data);
      }
    });
  }

  void chat(String query) {
    if (_socket == null) {
      print("WebSocket is not connected yet.");
      return;
    }
      print("Sending query: $query");
    _socket!.send(json.encode({'query': query}));
  }
}
