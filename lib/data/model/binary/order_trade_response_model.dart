import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/binary/binary_trade_response.dart';

class OrderTradeResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  OrderTradeResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory OrderTradeResponseModel.fromJson(Map<String, dynamic> json) => OrderTradeResponseModel(
        remark: json["remark"],
        status: json["status"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "remark": remark,
        "status": status,
        "message": message?.toJson(),
        "data": data,
      };
}

class Data {
  TradeHistoryData? binaryTrade;
  Data({
    this.binaryTrade,
  });
  factory Data.fromJson(Map<String, dynamic> json) => Data(
        binaryTrade: json["binary_trade"] != null ? TradeHistoryData.fromJson(json["binary_trade"]) : null,
      );
}
