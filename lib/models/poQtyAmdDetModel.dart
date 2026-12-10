// To parse this JSON data, do
//
//     final poQtyAmdDetModel = poQtyAmdDetModelFromJson(jsonString);

import 'dart:convert';

PoQtyAmdDetModel poQtyAmdDetModelFromJson(String str) => PoQtyAmdDetModel.fromJson(json.decode(str));

String poQtyAmdDetModelToJson(PoQtyAmdDetModel data) => json.encode(data.toJson());

class PoQtyAmdDetModel {
  bool? success;
  List<Result>? result;
  String? message;

  PoQtyAmdDetModel({
    this.success,
    this.result,
    this.message
  });

  factory PoQtyAmdDetModel.fromJson(Map<String, dynamic> json) => PoQtyAmdDetModel(
    success: json["success"],
    result: json["result"] == null ? [] : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
    message: json["message"]
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
    "message": message
  };
}

class Result {
  int? amdDetId;
  int? reqMasDetId;
  int? purOrdDetId;
  int? workOrdDetId;
  double? rate;
  double? sgstPercentage;
  double? cgstPercentage;
  double? igstPercentage;
  double? discntPercentage;
  bool? gstRevised;
  int? materialid;
  String? materialName;
  double? poqty;
  int? scale;
  String? scaleName;
  double? adDqty;
  double? balQty;
  double? lesSqty;
  double? inwqty;

  Result({
    this.amdDetId,
    this.reqMasDetId,
    this.purOrdDetId,
    this.workOrdDetId,
    this.rate,
    this.sgstPercentage,
    this.cgstPercentage,
    this.igstPercentage,
    this.discntPercentage,
    this.gstRevised,
    this.materialid,
    this.materialName,
    this.poqty,
    this.scale,
    this.scaleName,
    this.adDqty,
    this.balQty,
    this.lesSqty,
    this.inwqty,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    amdDetId: json["AmdDetId"],
    reqMasDetId: json["req_mas_det_id"],
    purOrdDetId: json["PurOrdDetId"],
    workOrdDetId: json["WorkOrdDetId"],
    rate: json["Rate"],
    sgstPercentage: json["SGSTPercentage"],
    cgstPercentage: json["CGSTPercentage"],
    igstPercentage: json["IGSTPercentage"],
    discntPercentage: json["DiscntPercentage"],
    gstRevised: json["GSTRevised"],
    materialid: json["Materialid"],
    materialName: json["MaterialName"],
    poqty: json["poqty"],
    scale: json["scale"],
    scaleName: json["ScaleName"],
    adDqty: json["ADDqty"],
    balQty: json["BalQty"],
    lesSqty: json["LESSqty"],
    inwqty: json["inwqty"],
  );

  Map<String, dynamic> toJson() => {
    "AmdDetId": amdDetId,
    "req_mas_det_id": reqMasDetId,
    "PurOrdDetId": purOrdDetId,
    "WorkOrdDetId": workOrdDetId,
    "Rate": rate,
    "SGSTPercentage": sgstPercentage,
    "CGSTPercentage": cgstPercentage,
    "IGSTPercentage": igstPercentage,
    "DiscntPercentage": discntPercentage,
    "GSTRevised": gstRevised,
    "Materialid": materialid,
    "MaterialName": materialName,
    "poqty": poqty,
    "scale": scale,
    "ScaleName": scaleName,
    "ADDqty": adDqty,
    "BalQty": balQty,
    "LESSqty": lesSqty,
    "inwqty": inwqty,
  };
}
