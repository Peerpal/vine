// To parse this JSON data, do
//
//     final p2PTradeDetailsResponseModel = p2PTradeDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/p2p/complete_trade_response_model.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';
import 'package:vinance/data/model/user/user_model.dart';

TradeSendMessageResponseModel p2PTradeDetailsResponseModelFromJson(String str) => TradeSendMessageResponseModel.fromJson(json.decode(str));

String p2PTradeDetailsResponseModelToJson(TradeSendMessageResponseModel data) => json.encode(data.toJson());

class TradeSendMessageResponseModel {
  String? remark;
  String? status;
  Message? message;
  TradeMessage? data;

  TradeSendMessageResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory TradeSendMessageResponseModel.fromJson(Map<String, dynamic> json) => TradeSendMessageResponseModel(
        remark: json["remark"],
        status: json["status"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : TradeMessage.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "remark": remark,
        "status": status,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}
