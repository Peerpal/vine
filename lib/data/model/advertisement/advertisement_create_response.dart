// To parse this JSON data, do
//
//     final advertisementCreateResponse = advertisementCreateResponseFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';

AdsPaymentInfoResponse advertisementCreateResponseFromJson(String str) => AdsPaymentInfoResponse.fromJson(json.decode(str));

String advertisementCreateResponseToJson(AdsPaymentInfoResponse data) => json.encode(data.toJson());

class AdsPaymentInfoResponse {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AdsPaymentInfoResponse({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AdsPaymentInfoResponse.fromJson(Map<String, dynamic> json) => AdsPaymentInfoResponse(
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
  String? coinPrice;
  String? currencyPrice;
  String? originalPrice;
  String? price;
  String? priceMargin;
  List<PaymentMethod>? paymentMethods;
  List<PaymentWindow>? paymentWindows;
  List<dynamic>? adPaymentMethodId;
  AdvertisementModel? ad;

  Data({
    this.coinPrice,
    this.currencyPrice,
    this.originalPrice,
    this.price,
    this.priceMargin,
    this.paymentMethods,
    this.paymentWindows,
    this.adPaymentMethodId,
    this.ad,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        coinPrice: json["coinPrice"].toString(),
        currencyPrice: json["currencyPrice"].toString(),
        originalPrice: json["originalPrice"].toString(),
        price: json["price"].toString(),
        priceMargin: json["priceMargin"].toString(),
        paymentMethods: json["paymentMethods"] == null ? [] : List<PaymentMethod>.from(json["paymentMethods"]!.map((x) => PaymentMethod.fromJson(x))),
        paymentWindows: json["paymentWindows"] == null ? [] : List<PaymentWindow>.from(json["paymentWindows"]!.map((x) => PaymentWindow.fromJson(x))),
        adPaymentMethodId: json["adPaymentMethodId"] == null ? [] : List<dynamic>.from(json["adPaymentMethodId"]!.map((x) => x)),
        ad: json["ad"] == null ? null : AdvertisementModel.fromJson(json["ad"]),
      );

  Map<String, dynamic> toJson() => {
        "coinPrice": coinPrice,
        "currencyPrice": currencyPrice,
        "originalPrice": originalPrice,
        "price": price,
        "priceMargin": priceMargin,
        "paymentMethods": paymentMethods == null ? [] : List<dynamic>.from(paymentMethods!.map((x) => x.toJson())),
        "paymentWindows": paymentWindows == null ? [] : List<dynamic>.from(paymentWindows!.map((x) => x.toJson())),
        "adPaymentMethodId": adPaymentMethodId == null ? [] : List<dynamic>.from(adPaymentMethodId!.map((x) => x)),
        "ad": ad?.toJson(),
      };
}

class PaymentMethod {
  String? id;
  String? name;
  String? slug;
  List<String>? supportedCurrency;
  String? status;
  String? formId;
  String? image;
  String? brandingColor;
  String? createdAt;
  String? updatedAt;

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
        id: json["id"].toString(),
        name: json["name"].toString(),
        slug: json["slug"].toString(),
        supportedCurrency: json["supported_currency"] == null ? [] : List<String>.from(json["supported_currency"]!.map((x) => x)),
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
