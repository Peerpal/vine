// To parse this JSON data, do
//
//     final allBinaryTradeResponseModel = allBinaryTradeResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/binary/binary_trade_response.dart';

AllBinaryTradeResponseModel allBinaryTradeResponseModelFromJson(String str) => AllBinaryTradeResponseModel.fromJson(json.decode(str));

String allBinaryTradeResponseModelToJson(AllBinaryTradeResponseModel data) => json.encode(data.toJson());

class AllBinaryTradeResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AllBinaryTradeResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AllBinaryTradeResponseModel.fromJson(Map<String, dynamic> json) => AllBinaryTradeResponseModel(
        remark: json["remark"],
        status: json["status"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "remark": remark,
        "status": status,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class Data {
  TradeData? trades;

  Data({
    this.trades,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        trades: json["trades"] == null ? null : TradeData.fromJson(json["trades"]),
      );

  Map<String, dynamic> toJson() => {
        "trades": trades?.toJson(),
      };
}

class TradeData {
  List<TradeHistoryData>? data;

  String? nextPageUrl;

  TradeData({
    this.data,
    this.nextPageUrl,
  });

  factory TradeData.fromJson(Map<String, dynamic> json) => TradeData(
        data: json["data"] == null ? [] : List<TradeHistoryData>.from(json["data"]!.map((x) => TradeHistoryData.fromJson(x))),
        nextPageUrl: json["next_page_url"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
      };
}
