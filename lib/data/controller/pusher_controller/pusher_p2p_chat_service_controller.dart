import 'dart:convert';

import 'package:get/get.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:vinance/core/utils/url_container.dart';
import 'package:vinance/data/controller/p2p/p2p_details_controller.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/services/api_service.dart';
import '../../../core/helper/string_format_helper.dart';
import 'package:logger/logger.dart';

class PusherP2pChatServiceController {
  ApiClient apiClient;
  P2pDetailsController controller;
  PusherP2pChatServiceController({required this.apiClient}) : controller = Get.find();

  PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();

  String _apiKey = "";
  String _cluster = "";

  Logger logger = Logger();

  void initPusher(String channelName) async {
    printx("$channelName ============");

    try {
      _apiKey = apiClient.getPusherConfigData().pusherAppKey ?? '';
      _cluster = apiClient.getPusherConfigData().pusherAppCluster ?? '';
      await pusher.init(
        apiKey: _apiKey,
        cluster: _cluster,
        onConnectionStateChange: (String a, String b) async {},
        onError: onError,
        onSubscriptionSucceeded: onSubscriptionSucceeded,
        onEvent: onEvent,
        onSubscriptionError: onSubscriptionError,
        onDecryptionFailure: (_, a) {},
        onMemberAdded: (_, a) {},
        onMemberRemoved: (_, a) {},
        onAuthorizer: onAuthorizer,
      );

      await pusher.subscribe(channelName: "private-$channelName");

      await pusher.connect();
    } catch (e) {
      printx("ERROR: $e");
    }
  }

  void onError(String message, int? code, dynamic e) {
    printx("onError: $message code: $code exception: $e");
  }

  void onSubscriptionError(String message, dynamic e) {
    printx("onSubscriptionError: $message Exception: $e");
  }

  Future<void> subscribeToChannel(String channelName, {String? eventType, required bool istrigger}) async {
    printx('inside subcribe');

    if (!istrigger) {
      await pusher.subscribe(
        channelName: channelName,
      );
    }

    printx('subscribed..... ');
  }

  void onSubscriptionSucceeded(String channelName, dynamic data) {
    printx("onSubscriptionSucceeded: $channelName data: $data");
    final me = pusher.getChannel(channelName)?.me;
    printx("Me: $me");
    printx('subscribed success');
  }

  void onEvent(PusherEvent event) {
    printx("Channel Name${event.channelName}");
    printx("Event name ${event.eventName}");
    logger.e(event.data);
    EventMessage msg = EventMessage.fromJson(jsonDecode(event.data));
    controller.addNewMessage(
      TradeMessage(
        id: (controller.messages.length + 1).toString(),
        tradeId: msg.tradeId,
        message: msg.message,
        senderId: msg.senderId,
        receiverId: msg.receiverId,
        adminId: msg.adminId,
        createdAt: msg.createdAt,
        updatedAt: msg.updatedAt,
      ),
    );
    printx("Message: ${msg.toJson()}");
  }

  onAuthorizer(String channelName, String socketId, options) async {
    socketId = socketId;
    var authUrl = "${UrlContainer.domainUrl}/${UrlContainer.pusherAuthApiURl}/$socketId/$channelName";
    var result = await http.post(
      Uri.parse(authUrl),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    var json = jsonDecode(result.body);
    return json;
  }
}

class EventMessage {
  String? id;
  String? tradeId;
  String? senderId;
  String? receiverId;
  String? adminId;
  String? message;
  dynamic attachment;
  String? createdAt;
  String? updatedAt;

  EventMessage({
    this.id,
    this.tradeId,
    this.senderId,
    this.receiverId,
    this.adminId,
    this.message,
    this.attachment,
    this.createdAt,
    this.updatedAt,
  });

  factory EventMessage.fromJson(Map<String, dynamic> json) => EventMessage(
        id: json["id"].toString(),
        tradeId: json["tradeId"].toString(),
        senderId: json["senderId"].toString(),
        receiverId: json["receiverId"].toString(),
        adminId: json["adminId"].toString(),
        message: json["message"],
        attachment: json["attachment"],
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tradeId": tradeId,
        "senderId": senderId,
        "receiverId": receiverId,
        "adminId": adminId,
        "message": message,
        "attachment": attachment,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
