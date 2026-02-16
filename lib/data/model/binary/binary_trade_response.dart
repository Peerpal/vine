// To parse this JSON data, do
//
//     final binaryTradeResponseModel = binaryTradeResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/auth/login/login_response_model.dart';
import 'package:vinance/data/model/market/market_data_list_model.dart';

BinaryTradeResponseModel binaryTradeResponseModelFromJson(String str) => BinaryTradeResponseModel.fromJson(json.decode(str));

String binaryTradeResponseModelToJson(BinaryTradeResponseModel data) => json.encode(data.toJson());

class BinaryTradeResponseModel {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  BinaryTradeResponseModel({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory BinaryTradeResponseModel.fromJson(Map<String, dynamic> json) => BinaryTradeResponseModel(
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
  String? pageTitle;
  MarketPairSingleData? activeCoin;
  List<TradeHistoryData>? runningTrades;
  List<TradeHistoryData>? closedTrades;
  List<MarketPairSingleData>? maxTradeCoinPairs;
  List<MarketPairSingleData>? minTradeCoinPairs;
  List<MarketPairSingleData>? allCoins;
  List<MarketPairSingleData>? dropDownMaxCoinPairs;
  List<String>? durations;

  Data({
    this.pageTitle,
    this.activeCoin,
    this.runningTrades,
    this.closedTrades,
    this.maxTradeCoinPairs,
    this.minTradeCoinPairs,
    this.allCoins,
    this.dropDownMaxCoinPairs,
    this.durations,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        pageTitle: json["pageTitle"],
        activeCoin: json["active_coin"] == null ? null : MarketPairSingleData.fromJson(json["active_coin"]),
        runningTrades: json["running_trades"] == null ? [] : List<TradeHistoryData>.from(json["running_trades"]!.map((x) => TradeHistoryData.fromJson(x))),
        closedTrades: json["closed_trades"] == null ? [] : List<TradeHistoryData>.from(json["closed_trades"]!.map((x) => TradeHistoryData.fromJson(x))),
        maxTradeCoinPairs: json["max_trade_coin_pairs"] == null ? [] : List<MarketPairSingleData>.from(json["max_trade_coin_pairs"]!.map((x) => MarketPairSingleData.fromJson(x))),
        minTradeCoinPairs: json["min_trade_coin_pairs"] == null ? [] : List<MarketPairSingleData>.from(json["min_trade_coin_pairs"]!.map((x) => MarketPairSingleData.fromJson(x))),
        allCoins: json["all_coins"] == null ? [] : List<MarketPairSingleData>.from(json["all_coins"]!.map((x) => MarketPairSingleData.fromJson(x))),
        dropDownMaxCoinPairs: json["drop_down_max_coin_pairs"] == null ? [] : List<MarketPairSingleData>.from(json["drop_down_max_coin_pairs"]!.map((x) => MarketPairSingleData.fromJson(x))),
        durations: json["durations"] == null ? [] : List<String>.from(json["durations"]!.map((x) => x.toString())),
      );

  Map<String, dynamic> toJson() => {
        "pageTitle": pageTitle,
        "active_coin": activeCoin?.toJson(),
        "running_trades": runningTrades == null ? [] : List<dynamic>.from(runningTrades!.map((x) => x)),
        "closed_trades": closedTrades == null ? [] : List<dynamic>.from(closedTrades!.map((x) => x)),
        "max_trade_coin_pairs": maxTradeCoinPairs == null ? [] : List<dynamic>.from(maxTradeCoinPairs!.map((x) => x.toJson())),
        "min_trade_coin_pairs": minTradeCoinPairs == null ? [] : List<dynamic>.from(minTradeCoinPairs!.map((x) => x.toJson())),
        "all_coins": allCoins == null ? [] : List<dynamic>.from(allCoins!.map((x) => x.toJson())),
        "drop_down_max_coin_pairs": dropDownMaxCoinPairs == null ? [] : List<dynamic>.from(dropDownMaxCoinPairs!.map((x) => x.toJson())),
        "durations": durations == null ? [] : List<dynamic>.from(durations!.map((x) => x)),
      };
}

//
class TradeHistoryData {
  String? id; //
  String? userId; //
  String? coinPairId; //
  String? amount;
  String? lastPrice;
  String? resultPrice;
  String? winAmount;
  String? profit;
  String? duration; //
  String? tradeEndedAt;
  String? direction;
  dynamic result;
  String? trx;
  String? winStatus; //
  String? status; //
  MarketPairSingleData? coinPairData;
  String? createdAt;
  String? updatedAt;

  TradeHistoryData({
    this.id,
    this.userId,
    this.coinPairId,
    this.amount,
    this.lastPrice,
    this.resultPrice,
    this.winAmount,
    this.profit,
    this.duration,
    this.tradeEndedAt,
    this.direction,
    this.result,
    this.trx,
    this.winStatus,
    this.status,
    this.coinPairData,
    this.createdAt,
    this.updatedAt,
  });

  factory TradeHistoryData.fromJson(Map<String, dynamic> json) => TradeHistoryData(
        id: json["id"].toString(),
        userId: json["user_id"].toString(),
        coinPairId: json["coin_pair_id"].toString(),
        amount: json["amount"].toString(),
        lastPrice: json["last_price"].toString(),
        resultPrice: json["result_price"].toString(),
        winAmount: json["win_amount"].toString(),
        profit: json["profit"].toString(),
        duration: json["duration"].toString(),
        tradeEndedAt: json["trade_ended_at"] == null ? null : json["trade_ended_at"].toString(),
        direction: json["direction"].toString(),
        result: json["result"].toString(),
        trx: json["trx"].toString(),
        winStatus: json["win_status"].toString(),
        status: json["status"].toString(),
        coinPairData: json["coin_pair"] == null ? null : MarketPairSingleData.fromJson(json["coin_pair"]),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "coin_pair_id": coinPairId,
        "amount": amount,
        "last_price": lastPrice,
        "result_price": resultPrice,
        "win_amount": winAmount,
        "profit": profit,
        "duration": duration,
        "trade_ended_at": tradeEndedAt,
        "direction": direction,
        "result": result,
        "trx": trx,
        "win_status": winStatus,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
