// To parse this JSON data, do
//
//     final advertisementSaveResponse = advertisementSaveResponseFromJson(jsonString);

import 'dart:convert';

import 'package:vinance/data/model/advertisement/advertisement_history_response.dart';
import 'package:vinance/data/model/auth/login/login_response_model.dart';

AdvertisementSaveResponse advertisementSaveResponseFromJson(String str) => AdvertisementSaveResponse.fromJson(json.decode(str));

String advertisementSaveResponseToJson(AdvertisementSaveResponse data) => json.encode(data.toJson());

class AdvertisementSaveResponse {
  String? remark;
  String? status;
  Message? message;
  Data? data;

  AdvertisementSaveResponse({
    this.remark,
    this.status,
    this.message,
    this.data,
  });

  factory AdvertisementSaveResponse.fromJson(Map<String, dynamic> json) => AdvertisementSaveResponse(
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
  CreateAdResponse? ad;
  AdvertisementModel? ads;

  Data({
    this.ad,
    this.ads,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        ad: json["ad"] == null ? null : CreateAdResponse.fromJson(json["ad"]),
        ads: json["ad"] == null ? null : AdvertisementModel.fromJson(json["ad"]),
      );

  Map<String, dynamic> toJson() => {
        "ad": ad?.toJson(),
        "ads": ads?.toJson(),
      };
}

class CreateAdResponse {
  String? completeStep;
  String? userId;
  String? type;
  String? assetId;
  String? fiatId;
  String? updatedAt;
  String? createdAt;
  String? id;

  CreateAdResponse({
    this.completeStep,
    this.userId,
    this.type,
    this.assetId,
    this.fiatId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory CreateAdResponse.fromJson(Map<String, dynamic> json) => CreateAdResponse(
        completeStep: json["complete_step"].toString(),
        userId: json["user_id"].toString(),
        type: json["type"].toString(),
        assetId: json["asset_id"].toString(),
        fiatId: json["fiat_id"].toString(),
        updatedAt: json["updated_at"] == null ? null : json["updated_at"].toString(),
        createdAt: json["created_at"] == null ? null : json["created_at"].toString(),
        id: json["id"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "complete_step": completeStep,
        "user_id": userId,
        "type": type,
        "asset_id": assetId,
        "fiat_id": fiatId,
        "updated_at": updatedAt,
        "created_at": createdAt,
        "id": id,
      };
}
