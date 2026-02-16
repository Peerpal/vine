import 'dart:convert';
import 'package:vinance/data/model/advertisement/advertisement_create_response.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/user/user_model.dart';
import 'package:vinance/view/screens/advertisement/history/widget/advertisement_card.dart';

TradeHistoryResponseModel completeTradeResponseModelFromJson(String str) => TradeHistoryResponseModel.fromJson(json.decode(str));

String completeTradeResponseModelToJson(TradeHistoryResponseModel data) => json.encode(data.toJson());

class TradeHistoryResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  TradeHistoryResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory TradeHistoryResponseModel.fromJson(Map<String, dynamic> json) => TradeHistoryResponseModel(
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
  MainData? trades;

  Data({
    this.trades,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        trades: json["trades"] == null ? null : MainData.fromJson(json["trades"]),
      );

  Map<String, dynamic> toJson() => {
        "trades": trades?.toJson(),
      };
}

class MainData {
  List<TradeData>? data;
  dynamic nextPageUrl;

  MainData({
    this.data,
    this.nextPageUrl,
  });

  factory MainData.fromJson(Map<String, dynamic> json) => MainData(
        data: json["data"] == null ? [] : List<TradeData>.from(json["data"]!.map((x) => TradeData.fromJson(x))),
        nextPageUrl: json["next_page_url"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
      };
}

class TradeData {
  String? id; //
  String? uid;
  String? type; //
  String? adId; //
  String? buyerId; //
  String? sellerId; //
  String? paymentMethodId; //
  String? paymentWindowId; //
  String? assetAmount;
  String? fiatAmount;
  String? price;
  String? status; //
  String? charge;
  String? createdAt;
  String? updatedAt;
  AdvertisementModel? ad;
  User? buyer;
  User? seller;
  PaymentMethod? paymentMethod;

  TradeData({
    this.id,
    this.uid,
    this.type,
    this.adId,
    this.buyerId,
    this.sellerId,
    this.paymentMethodId,
    this.paymentWindowId,
    this.assetAmount,
    this.fiatAmount,
    this.price,
    this.status,
    this.charge,
    this.createdAt,
    this.updatedAt,
    this.ad,
    this.buyer,
    this.seller,
    this.paymentMethod,
  });

  factory TradeData.fromJson(Map<String, dynamic> json) => TradeData(
        id: json["id"].toString(),
        uid: json["uid"].toString(),
        type: json["type"].toString(),
        adId: json["ad_id"].toString(),
        buyerId: json["buyer_id"].toString(),
        sellerId: json["seller_id"].toString(),
        paymentMethodId: json["payment_method_id"].toString(),
        paymentWindowId: json["payment_window_id"].toString(),
        assetAmount: json["asset_amount"].toString(),
        fiatAmount: json["fiat_amount"].toString(),
        price: json["price"].toString(),
        status: json["status"].toString(),
        charge: json["charge"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
        ad: json["ad"] != null ? AdvertisementModel.fromJson(json["ad"]) : null,
        buyer: json["buyer"] == null ? null : User.fromJson(json["buyer"]),
        seller: json["seller"] == null ? null : User.fromJson(json["seller"]),
        paymentMethod: json["payment_method"] == null ? null : PaymentMethod.fromJson(json["payment_method"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "uid": uid,
        "type": type,
        "ad_id": adId,
        "buyer_id": buyerId,
        "seller_id": sellerId,
        "payment_method_id": paymentMethodId,
        "payment_window_id": paymentWindowId,
        "asset_amount": assetAmount,
        "fiat_amount": fiatAmount,
        "price": price,
        "status": status,
        "charge": charge,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "ad": ad,
        "buyer": buyer?.toJson(),
        "seller": seller?.toJson(),
        "payment_method": paymentMethod?.toJson(),
      };
}
