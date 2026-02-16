// To parse this JSON data, do
//
//     final p2PAdvertiserProfileResponseModel = p2PAdvertiserProfileResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/p2p/p2p_trade_details_response_model.dart';

import '../auth/login/login_response_model.dart';
import '../user/user_model.dart';

P2PAdvertiserProfileResponseModel p2PAdvertiserProfileResponseModelFromJson(String str) => P2PAdvertiserProfileResponseModel.fromJson(json.decode(str));

String p2PAdvertiserProfileResponseModelToJson(P2PAdvertiserProfileResponseModel data) => json.encode(data.toJson());

class P2PAdvertiserProfileResponseModel {
  String? remark;
  String? status;
  Message? message;
  P2PAdvertiserProfileData? data;

  P2PAdvertiserProfileResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory P2PAdvertiserProfileResponseModel.fromJson(Map<String, dynamic> json) => P2PAdvertiserProfileResponseModel(
        remark: json["remark"],
        status: json["status"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : P2PAdvertiserProfileData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "remark": remark,
        "status": status,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class P2PAdvertiserProfileData {
  User? advertiser;
  FeedbackDetails? feedback;
  List<TradeFeedback>? tradeFeedbacks;
  AdvertiserWidget? widget;
  Ads? ads;
  List<PaymentMethod>? paymentMethods;

  P2PAdvertiserProfileData({
    this.advertiser,
    this.feedback,
    this.tradeFeedbacks,
    this.widget,
    this.ads,
    this.paymentMethods,
  });

  factory P2PAdvertiserProfileData.fromJson(Map<String, dynamic> json) => P2PAdvertiserProfileData(
        advertiser: json["advertiser"] == null ? null : User.fromJson(json["advertiser"]),
        feedback: json["feedback"] == null ? null : FeedbackDetails.fromJson(json["feedback"]),
        tradeFeedbacks: json["trade_feedbacks"] == null ? [] : List<TradeFeedback>.from(json["trade_feedbacks"]!.map((x) => TradeFeedback.fromJson(x))),
        widget: json["widget"] == null ? null : AdvertiserWidget.fromJson(json["widget"]),
        ads: json["ads"] == null ? null : Ads.fromJson(json["ads"]),
        paymentMethods: json["payment_methods"] == null ? [] : List<PaymentMethod>.from(json["payment_methods"]!.map((x) => PaymentMethod.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "advertiser": advertiser?.toJson(),
        "feedback": feedback?.toJson(),
        "trade_feedbacks": tradeFeedbacks == null ? [] : List<dynamic>.from(tradeFeedbacks!.map((x) => x.toJson())),
        "widget": widget?.toJson(),
        "ads": ads?.toJson(),
        "payment_methods": paymentMethods == null ? [] : List<dynamic>.from(paymentMethods!.map((x) => x.toJson())),
      };
}

class Ads {
  List<AdvertisementModel>? buy;
  List<AdvertisementModel>? sell;
  String? totalAd;
  String? activeAd;
  String? inactiveAd;
  Ads({
    this.buy,
    this.sell,
    this.totalAd,
    this.activeAd,
    this.inactiveAd,
  });

  factory Ads.fromJson(Map<String, dynamic> json) => Ads(
        buy: json["buy"] == null ? [] : List<AdvertisementModel>.from(json["buy"]!.map((x) => AdvertisementModel.fromJson(x))),
        sell: json["sell"] == null ? [] : List<AdvertisementModel>.from(json["sell"]!.map((x) => AdvertisementModel.fromJson(x))),
        totalAd: json["total_ad"]?.toString(),
        activeAd: json["active_ad"]?.toString(),
        inactiveAd: json["inactive_ad"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "buy": buy == null ? [] : List<dynamic>.from(buy!.map((x) => x.toJson())),
        "sell": sell == null ? [] : List<dynamic>.from(sell!.map((x) => x.toJson())),
        "total_ad": totalAd,
        "active_ad": activeAd,
        "inactive_ad": inactiveAd,
      };
}

class BuyPaymentMethod {
  int? id;
  int? adId;
  int? paymentMethodId;
  String? createdAt;
  String? updatedAt;
  PaymentMethodPaymentMethod? paymentMethod;

  BuyPaymentMethod({
    this.id,
    this.adId,
    this.paymentMethodId,
    this.createdAt,
    this.updatedAt,
    this.paymentMethod,
  });

  factory BuyPaymentMethod.fromJson(Map<String, dynamic> json) => BuyPaymentMethod(
        id: json["id"],
        adId: json["ad_id"],
        paymentMethodId: json["payment_method_id"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        paymentMethod: json["payment_method"] == null ? null : PaymentMethodPaymentMethod.fromJson(json["payment_method"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ad_id": adId,
        "payment_method_id": paymentMethodId,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "payment_method": paymentMethod?.toJson(),
      };
}

class AdvertiserWidget {
  String? totalTrade;
  String? runningTrade;
  String? completedTrade;
  String? reportedTrade;
  String? lastTrade;

  AdvertiserWidget({
    this.totalTrade,
    this.runningTrade,
    this.completedTrade,
    this.reportedTrade,
    this.lastTrade,
  });

  factory AdvertiserWidget.fromJson(Map<String, dynamic> json) => AdvertiserWidget(
        totalTrade: json["total_trade"]?.toString(),
        runningTrade: json["running_trade"]?.toString(),
        completedTrade: json["completed_trade"]?.toString(),
        reportedTrade: json["reported_trade"]?.toString(),
        lastTrade: json["last_trade"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "total_trade": totalTrade,
        "running_trade": runningTrade,
        "completed_trade": completedTrade,
        "reported_trade": reportedTrade,
        "last_trade": lastTrade,
      };
}
