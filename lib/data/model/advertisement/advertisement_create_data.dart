// To parse this JSON data, do
//
//     final advertisement = advertisementFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';

AdvertisementCreateDataResponseModel advertisementFromJson(String str) => AdvertisementCreateDataResponseModel.fromJson(json.decode(str));

String advertisementToJson(AdvertisementCreateDataResponseModel data) => json.encode(data.toJson());

class AdvertisementCreateDataResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AdvertisementCreateDataResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AdvertisementCreateDataResponseModel.fromJson(Map<String, dynamic> json) => AdvertisementCreateDataResponseModel(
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
  List<CoinModel>? coins;
  List<CoinModel>? currencies;
  AdvertisementModel? ad;

  Data({
    this.coins,
    this.currencies,
    this.ad,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        coins: json["coins"] == null ? [] : List<CoinModel>.from(json["coins"]!.map((x) => CoinModel.fromJson(x))),
        currencies: json["currencies"] == null ? [] : List<CoinModel>.from(json["currencies"]!.map((x) => CoinModel.fromJson(x))),
        ad: json["ad"] != null ? AdvertisementModel.fromJson(json['ad']) : null,
      );

  Map<String, dynamic> toJson() => {
        "coins": coins == null ? [] : List<dynamic>.from(coins!.map((x) => x.toJson())),
        "currencies": currencies == null ? [] : List<dynamic>.from(currencies!.map((x) => x.toJson())),
        "ad": ad,
      };
}

class CoinModel {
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
  MarketData? marketData;

  CoinModel({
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
    this.marketData,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) => CoinModel(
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
        marketData: json["market_data"] == null ? null : MarketData.fromJson(json["market_data"]),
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
        "market_data": marketData?.toJson(),
      };
}

class MarketData {
  String? currencyId;
  String? price;

  MarketData({
    this.currencyId,
    this.price,
  });

  factory MarketData.fromJson(Map<String, dynamic> json) => MarketData(
        currencyId: json["currency_id"].toString(),
        price: json["price"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "currency_id": currencyId,
        "price": price,
      };
}
