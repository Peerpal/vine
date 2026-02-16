// import 'dart:async';
// import 'dart:convert';
// import 'package:interactive_chart/interactive_chart.dart';
// import 'package:vinance/core/helper/string_format_helper.dart';
// import 'package:web_socket_channel/web_socket_channel.dart';
// import 'package:web_socket_channel/status.dart' as status;

// class WebSocketServiceClient {
//   // Singleton instance
//   static final WebSocketServiceClient _instance = WebSocketServiceClient._internal();

//   factory WebSocketServiceClient() => _instance;

//   WebSocketServiceClient._internal();

//   // WebSocket channel
//   WebSocketChannel? _channel;

//   // Stream controller for broadcasting messages
//   final StreamController<CandleData> _messageController = StreamController.broadcast();

//   // Stream getter to allow listeners to subscribe
//   Stream<CandleData> get messages => _messageController.stream;

//   // Connection status
//   bool get isConnected => _channel != null;

//   /// Connect to the WebSocket server
//   Future<void> connect() async {
//     if (isConnected) {
//       printx('Already connected to WebSocket.');
//       return;
//     }

//     final wsUrl = Uri.parse('wss://stream.binance.com:9443/ws/btcusdt@kline_1s');
//     try {
//       _channel = WebSocketChannel.connect(wsUrl);
//       printx('Connected to WebSocket.');

//       // Listen to incoming messages
//       _channel!.stream.listen(
//         (message) {
//           CandleData modify = parseCandleData(message);
//           printx('Message received: ${modify.open}');
//           _messageController.add(modify); // Broadcast to listeners
//         },
//         onError: (error) {
//           printx('WebSocket error: $error');
//           disconnect();
//         },
//         onDone: () {
//           printx('WebSocket connection closed.');
//           disconnect();
//         },
//       );
//     } catch (e) {
//       printx('Failed to connect to WebSocket: $e');
//       disconnect();
//     }
//   }

//   void disconnect() {
//     if (_channel != null) {
//       printx('Closing WebSocket connection.');
//       _channel!.sink.close(status.goingAway);
//       _channel = null;
//     }
//     _messageController.close();
//   }

//   void dispose() {
//     disconnect();
//   }
// }

// CandleData parseCandleData(String message) {
//   final Map<String, dynamic> event = json.decode(message);
//   final kline = event['k'];
//   printx(event);
//   return CandleData(
//     timestamp: kline['t'], // Start time of the candlestick
//     open: double.parse(kline['o']), // Open price
//     high: double.parse(kline['h']), // High price
//     low: double.parse(kline['l']), // Low price
//     close: double.parse(kline['c']), // Close price
//     volume: double.parse(kline['v']), // Volume
//   );
// }
