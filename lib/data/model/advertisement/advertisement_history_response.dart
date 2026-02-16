// To parse this JSON data, do
//
//     final advertisementHistory = advertisementHistoryFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/user/user_model.dart';

AdvertisementHistoryResponseModel advertisementHistoryFromJson(String str) => AdvertisementHistoryResponseModel.fromJson(json.decode(str));

String advertisementHistoryToJson(AdvertisementHistoryResponseModel data) => json.encode(data.toJson());

class AdvertisementHistoryResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AdvertisementHistoryResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AdvertisementHistoryResponseModel.fromJson(Map<String, dynamic> json) => AdvertisementHistoryResponseModel(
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
  MainAds? ads;

  Data({
    this.ads,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        ads: json["ads"] == null ? null : MainAds.fromJson(json["ads"]),
      );

  Map<String, dynamic> toJson() => {
        "ads": ads?.toJson(),
      };
}

class MainAds {
  List<AdvertisementModel>? data;
  dynamic nextPageUrl;

  MainAds({
    this.data,
    this.nextPageUrl,
  });

  factory MainAds.fromJson(Map<String, dynamic> json) => MainAds(
        data: json["data"] == null ? [] : List<AdvertisementModel>.from(json["data"]!.map((x) => AdvertisementModel.fromJson(x))),
        nextPageUrl: json["next_page_url"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
      };
}

class AdvertisementModel {
  String? id;
  String? type;
  String? userId;
  String? assetId;
  String? fiatId;
  String? paymentWindowId;
  String? priceType;
  String? price;
  String? priceMargin;
  String? minimumAmount;
  String? maximumAmount;
  String? paymentDetails;
  String? termsOfTrade;
  String? autoReplayText;
  String? status;
  String? completeStep;
  String? createdAt;
  String? updatedAt;
  String? balance;
  String? publishStatus;
  String? tradesCount;
  String? totalTrade;
  AdvertisementAsset? asset;
  AdvertisementAsset? fiat;
  User? user;
  PaymentWindow? paymentWindow;
  List<PaymentMethodElement>? paymentMethods;

  AdvertisementModel({
    this.id,
    this.type,
    this.userId,
    this.assetId,
    this.fiatId,
    this.paymentWindowId,
    this.priceType,
    this.price,
    this.priceMargin,
    this.minimumAmount,
    this.maximumAmount,
    this.paymentDetails,
    this.termsOfTrade,
    this.autoReplayText,
    this.status,
    this.completeStep,
    this.createdAt,
    this.updatedAt,
    this.balance,
    this.publishStatus,
    this.totalTrade,
    this.tradesCount,
    this.asset,
    this.fiat,
    this.user,
    this.paymentWindow,
    this.paymentMethods,
  });

  factory AdvertisementModel.fromJson(Map<String, dynamic> json) => AdvertisementModel(
        id: json["id"].toString(),
        type: json["type"].toString(),
        userId: json["user_id"].toString(),
        assetId: json["asset_id"].toString(),
        fiatId: json["fiat_id"].toString(),
        paymentWindowId: json["payment_window_id"] != null ? json["payment_window_id"].toString() : '0',
        priceType: json["price_type"].toString(),
        price: json["price"].toString(),
        priceMargin: json["price_margin"].toString(),
        minimumAmount: json["minimum_amount"].toString(),
        maximumAmount: json["maximum_amount"].toString(),
        paymentDetails: json["payment_details"].toString(),
        termsOfTrade: json["terms_of_trade"].toString(),
        autoReplayText: json["auto_replay_text"].toString(),
        status: json["status"].toString(),
        completeStep: json["complete_step"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
        balance: json["balance"].toString(),
        publishStatus: json["publish_status"].toString(),
        totalTrade: json["total_trade"].toString(),
        tradesCount: json["trades_count"].toString(),
        asset: json["asset"] == null ? null : AdvertisementAsset.fromJson(json["asset"]),
        fiat: json["fiat"] == null ? null : AdvertisementAsset.fromJson(json["fiat"]),
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        paymentWindow: json["payment_window"] == null ? null : PaymentWindow.fromJson(json["payment_window"]),
        paymentMethods: json["payment_methods"] == null ? [] : List<PaymentMethodElement>.from(json["payment_methods"]!.map((x) => PaymentMethodElement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "user_id": userId,
        "asset_id": assetId,
        "fiat_id": fiatId,
        "payment_window_id": paymentWindowId,
        "price_type": priceType,
        "price": price,
        "price_margin": priceMargin,
        "minimum_amount": minimumAmount,
        "maximum_amount": maximumAmount,
        "payment_details": paymentDetails,
        "terms_of_trade": termsOfTrade,
        "auto_replay_text": autoReplayText,
        "status": status,
        "complete_step": completeStep,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "balance": balance,
        "publish_status": publishStatus,
        "asset": asset?.toJson(),
        "fiat": fiat?.toJson(),
        "payment_window": paymentWindow?.toJson(),
        "payment_methods": paymentMethods == null ? [] : List<dynamic>.from(paymentMethods!.map((x) => x.toJson())),
      };
}

class AdvertisementAsset {
  String? id;
  String? type;
  String? name;
  String? sign;
  String? symbol;
  dynamic image;
  String? rate;
  String? ranking;
  String? status;
  String? highlightedCoin;
  String? p2PSn;
  String? lastUpdate;
  String? createdAt;
  String? updatedAt;
  String? imageUrl;

  AdvertisementAsset({
    this.id,
    this.type,
    this.name,
    this.sign,
    this.symbol,
    this.image,
    this.rate,
    this.ranking,
    this.status,
    this.highlightedCoin,
    this.p2PSn,
    this.lastUpdate,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
  });

  factory AdvertisementAsset.fromJson(Map<String, dynamic> json) => AdvertisementAsset(
        id: json["id"].toString(),
        type: json["type"].toString(),
        name: json["name"].toString(),
        sign: json["sign"].toString(),
        symbol: json["symbol"].toString(),
        image: json["image"].toString(),
        rate: json["rate"].toString(),
        ranking: json["ranking"].toString(),
        status: json["status"].toString(),
        highlightedCoin: json["highlighted_coin"].toString(),
        p2PSn: json["p2p_sn"].toString(),
        lastUpdate: json["last_update"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
        imageUrl: json["image_url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "name": name,
        "sign": sign,
        "symbol": symbol,
        "image": image,
        "rate": rate,
        "ranking": ranking,
        "status": status,
        "highlighted_coin": highlightedCoin,
        "p2p_sn": p2PSn,
        "last_update": lastUpdate,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "image_url": imageUrl,
      };
}

class PaymentMethodElement {
  String? id;
  String? adId;
  String? paymentMethodId;
  String? createdAt;
  String? updatedAt;
  PaymentMethodPaymentMethod? paymentMethod;

  PaymentMethodElement({
    this.id,
    this.adId,
    this.paymentMethodId,
    this.createdAt,
    this.updatedAt,
    this.paymentMethod,
  });

  factory PaymentMethodElement.fromJson(Map<String, dynamic> json) => PaymentMethodElement(
        id: json["id"].toString(),
        adId: json["ad_id"].toString(),
        paymentMethodId: json["payment_method_id"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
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

class PaymentMethodPaymentMethod {
  String? id; //
  String? name;
  String? slug;
  List<String>? supportedCurrency;
  String? status; //
  String? formId; //
  String? image;
  String? brandingColor;
  String? createdAt;
  String? updatedAt;

  PaymentMethodPaymentMethod({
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

  factory PaymentMethodPaymentMethod.fromJson(Map<String, dynamic> json) => PaymentMethodPaymentMethod(
        id: json["id"].toString(),
        name: json["name"].toString(),
        slug: json["slug"].toString(),
        supportedCurrency: json["supported_currency"] == null ? [] : List<String>.from(json["supported_currency"]!.map((x) => x.toString())),
        status: json["status"].toString(),
        formId: json["form_id"].toString(),
        image: json["image"].toString(),
        brandingColor: json["branding_color"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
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
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}

class PaymentWindow {
  String? id;
  String? minute;
  String? status;
  String? createdAt;
  String? updatedAt;

  PaymentWindow({
    this.id,
    this.minute,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentWindow.fromJson(Map<String, dynamic> json) => PaymentWindow(
        id: json["id"].toString(),
        minute: json["minute"].toString(),
        status: json["status"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "minute": minute,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
