// To parse this JSON data, do
//
//     final p2PTradeDetailsResponseModel = p2PTradeDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/p2p/complete_trade_response_model.dart';
import 'package:vinance/data/model/user/user_model.dart';

P2PTradeDetailsResponseModel p2PTradeDetailsResponseModelFromJson(String str) => P2PTradeDetailsResponseModel.fromJson(json.decode(str));

String p2PTradeDetailsResponseModelToJson(P2PTradeDetailsResponseModel data) => json.encode(data.toJson());

class P2PTradeDetailsResponseModel {
  String? remark;
  String? status;
  Message? message;
  TradeDetailsData? data;

  P2PTradeDetailsResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory P2PTradeDetailsResponseModel.fromJson(Map<String, dynamic> json) => P2PTradeDetailsResponseModel(
        remark: json["remark"],
        status: json["status"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : TradeDetailsData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "remark": remark,
        "status": status,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class TradeDetailsData {
  TradeData? trade;
  User? user;
  SellerPaymentMethod? sellerPaymentMethod;
  User? trader;
  List<TradeMessage>? messages;
  FeedbackDetails? feedback;
  TradeFeedback? tradeFeedback;
  String? feedbackAbility;
  String? paymentTimeRemind;
  String? paymentTimeRemindInSecond;
  AdvertisementModel? ad;
  String? type;
  String? coinWalletBalance;
  TradeDetailsData({
    this.trade,
    this.user,
    this.sellerPaymentMethod,
    this.trader,
    this.messages,
    this.feedback,
    this.tradeFeedback,
    this.feedbackAbility,
    this.paymentTimeRemind,
    this.paymentTimeRemindInSecond,
    this.ad,
    this.type,
    this.coinWalletBalance,
  });

  factory TradeDetailsData.fromJson(Map<String, dynamic> json) => TradeDetailsData(
        trade: json["trade"] == null ? null : TradeData.fromJson(json["trade"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        sellerPaymentMethod: json["seller_payment_method"] == null ? null : SellerPaymentMethod.fromJson(json["seller_payment_method"]),
        trader: json["trader"] == null ? null : User.fromJson(json["trader"]),
        messages: json["messages"] == null ? [] : List<TradeMessage>.from(json["messages"]!.map((x) => TradeMessage.fromJson(x))),
        feedback: json["feedback"] == null ? null : FeedbackDetails.fromJson(json["feedback"]),
        tradeFeedback: json["trade_feedback"] == null ? null : TradeFeedback.fromJson(json["trade_feedback"]),
        feedbackAbility: json["feedback_ability"].toString(),
        paymentTimeRemind: json["payment_time_remind"]?.toString(),
        paymentTimeRemindInSecond: json["payment_time_remind_in_second"].toString(),
        ad: json["ad"] == null ? null : AdvertisementModel.fromJson(json["ad"]),
        type: json["type"].toString(),
        coinWalletBalance: json["coin_wallet_balance"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "trade": trade?.toJson(),
        "user": user?.toJson(),
        "seller_payment_method": sellerPaymentMethod?.toJson(),
        "trader": trader?.toJson(),
        "messages": messages == null ? [] : List<TradeMessage>.from(messages!.map((x) => x.toJson())),
        "feedback": feedback?.toJson(),
        "trade_feedback": tradeFeedback,
        "feedback_ability": feedbackAbility,
        "payment_time_remind": paymentTimeRemind,
        "payment_time_remind_in_second": paymentTimeRemindInSecond,
        "ad": ad?.toJson(),
        "type": type,
        "coin_wallet_balance": coinWalletBalance,
      };
}

class FeedbackDetails {
  String? positive;
  String? negative;
  String? total;
  String? positivePercentage;
  String? negativePercentage;

  FeedbackDetails({
    this.positive,
    this.negative,
    this.total,
    this.positivePercentage,
    this.negativePercentage,
  });

  factory FeedbackDetails.fromJson(Map<String, dynamic> json) => FeedbackDetails(
        positive: json["positive"].toString(),
        negative: json["negative"].toString(),
        total: json["total"].toString(),
        positivePercentage: json["positive_percentage"].toString(),
        negativePercentage: json["negative_percentage"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "positive": positive,
        "negative": negative,
        "total": total,
        "positive_percentage": positivePercentage,
        "negative_percentage": negativePercentage,
      };
}

class TradeFeedback {
  String? id;
  String? userId;
  String? provideBy;
  String? type;
  String? tradeId;
  String? comment;
  String? createdAt;
  String? updatedAt;
  User? feedbackProvider;
  TradeFeedback({
    this.id,
    this.userId,
    this.provideBy,
    this.type,
    this.tradeId,
    this.comment,
    this.createdAt,
    this.updatedAt,
    this.feedbackProvider,
  });

  factory TradeFeedback.fromJson(Map<String, dynamic> json) => TradeFeedback(
        id: json["id"].toString(),
        userId: json["user_id"].toString(),
        provideBy: json["provide_by"].toString(),
        type: json["type"].toString(),
        tradeId: json["trade_id"].toString(),
        comment: json["comment"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
        feedbackProvider: json["feedback_provider"] == null ? null : User.fromJson(json["feedback_provider"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "provide_by": provideBy,
        "type": type,
        "trade_id": tradeId,
        "comment": comment,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "feedback_provider": feedbackProvider?.toJson(),
      };
}

class TradeMessage {
  String? id;
  String? tradeId;
  String? senderId;
  String? receiverId;
  String? adminId;
  String? message;
  dynamic attachment;
  String? createdAt;
  String? updatedAt;

  TradeMessage({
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

  factory TradeMessage.fromJson(Map<String, dynamic> json) => TradeMessage(
        id: json["id"].toString(),
        tradeId: json["trade_id"].toString(),
        senderId: json["sender_id"].toString(),
        receiverId: json["receiver_id"].toString(),
        adminId: json["admin_id"].toString(),
        message: json["message"],
        attachment: json["attachment"],
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trade_id": tradeId,
        "sender_id": senderId,
        "receiver_id": receiverId,
        "admin_id": adminId,
        "message": message,
        "attachment": attachment,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class SellerPaymentMethod {
  String? id;
  String? userId;
  String? paymentMethodId;
  List<UserData>? userData;
  String? remark;
  String? createdAt;
  String? updatedAt;

  SellerPaymentMethod({
    this.id,
    this.userId,
    this.paymentMethodId,
    this.userData,
    this.remark,
    this.createdAt,
    this.updatedAt,
  });

  factory SellerPaymentMethod.fromJson(Map<String, dynamic> json) => SellerPaymentMethod(
        id: json["id"].toString(),
        userId: json["user_id"].toString(),
        paymentMethodId: json["payment_method_id"].toString(),
        userData: json["user_data"] == null ? [] : List<UserData>.from(json["user_data"]!.map((x) => UserData.fromJson(x))),
        remark: json["remark"],
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "payment_method_id": paymentMethodId,
        "user_data": userData == null ? [] : List<dynamic>.from(userData!.map((x) => x.toJson())),
        "remark": remark,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class UserData {
  String? name;
  String? type;
  String? value;

  UserData({
    this.name,
    this.type,
    this.value,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        name: json["name"],
        type: json["type"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "type": type,
        "value": value,
      };
}

class PaymentMethod {
  int? id;
  String? name;
  String? slug;
  List<String>? supportedCurrency;
  int? status;
  int? formId;
  dynamic image;
  String? brandingColor;
  DateTime? createdAt;
  DateTime? updatedAt;

  PaymentMethod({
    this.id,
    this.name,
    this.slug,
    this.supportedCurrency,
    this.status,
    this.formId,
    this.image,
    this.brandingColor,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) => PaymentMethod(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        supportedCurrency: json["supported_currency"] == null ? [] : List<String>.from(json["supported_currency"]!.map((x) => x)),
        status: json["status"],
        formId: json["form_id"],
        image: json["image"],
        brandingColor: json["branding_color"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "supported_currency": supportedCurrency == null ? [] : List<dynamic>.from(supportedCurrency!.map((x) => x)),
        "status": status,
        "form_id": formId,
        "image": image,
        "branding_color": brandingColor,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class PaymentWindow {
  int? id;
  int? minute;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  PaymentWindow({
    this.id,
    this.minute,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentWindow.fromJson(Map<String, dynamic> json) => PaymentWindow(
        id: json["id"],
        minute: json["minute"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "minute": minute,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}
