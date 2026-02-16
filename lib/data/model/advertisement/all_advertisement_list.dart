// To parse this JSON data, do
//
//     final allAdvertisementResponseModel = allAdvertisementResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_create_data.dart';
import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/country_model/country_model.dart';

AllAdvertisementResponseModel allAdvertisementResponseModelFromJson(String str) => AllAdvertisementResponseModel.fromJson(json.decode(str));

String allAdvertisementResponseModelToJson(AllAdvertisementResponseModel data) => json.encode(data.toJson());

class AllAdvertisementResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AllAdvertisementResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AllAdvertisementResponseModel.fromJson(Map<String, dynamic> json) => AllAdvertisementResponseModel(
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
  String? totalAds;
  List<CoinModel>? coins;
  List<AdvertisementModel>? ads;
  dynamic sections;
  String? type;
  List<Countries>? countries;
  List<CoinModel>? currencies;
  List<PaymentMethodPaymentMethod>? paymentMethods;
  List<dynamic>? requestedCurrencyPaymentMethods;

  Data({
    this.totalAds,
    this.coins,
    this.ads,
    this.sections,
    this.type,
    this.countries,
    this.currencies,
    this.paymentMethods,
    this.requestedCurrencyPaymentMethods,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        totalAds: json["total_ads"].toString(),
        coins: json["coins"] == null ? [] : List<CoinModel>.from(json["coins"]!.map((x) => CoinModel.fromJson(x))),
        ads: json["ads"] == null ? [] : List<AdvertisementModel>.from(json["ads"]!.map((x) => AdvertisementModel.fromJson(x))),
        sections: json["sections"],
        type: json["type"],
        currencies: json["currencies"] == null ? [] : List<CoinModel>.from(json["currencies"]!.map((x) => CoinModel.fromJson(x))),
        countries: json["countries"] == null ? [] : List<Countries>.from(json["countries"]!.map((x) => Countries.fromJson(x))),
        paymentMethods: json["payment_methods"] == null ? [] : List<PaymentMethodPaymentMethod>.from(json["payment_methods"]!.map((x) => PaymentMethodPaymentMethod.fromJson(x))),
        requestedCurrencyPaymentMethods: json["requested_currency_payment_methods"] == null ? [] : List<dynamic>.from(json["requested_currency_payment_methods"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "total_ads": totalAds,
        "coins": coins == null ? [] : List<dynamic>.from(coins!.map((x) => x.toJson())),
        "ads": ads == null ? [] : List<dynamic>.from(ads!.map((x) => x.toJson())),
        "sections": sections,
        "type": type,
        "countries": countries == null ? [] : List<dynamic>.from(countries!.map((e) => e)),
        "currencies": currencies == null ? [] : List<dynamic>.from(currencies!.map((x) => x.toJson())),
        "payment_methods": paymentMethods == null ? [] : List<dynamic>.from(paymentMethods!.map((x) => x.toJson())),
        "requested_currency_payment_methods": requestedCurrencyPaymentMethods == null ? [] : List<dynamic>.from(requestedCurrencyPaymentMethods!.map((x) => x)),
      };
}
