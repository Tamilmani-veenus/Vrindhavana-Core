// To parse this JSON data, do
//
//     final poQtyAmdInwListModel = poQtyAmdInwListModelFromJson(jsonString);

import 'dart:convert';

PoQtyAmdInwListModel poQtyAmdInwListModelFromJson(String str) => PoQtyAmdInwListModel.fromJson(json.decode(str));

String poQtyAmdInwListModelToJson(PoQtyAmdInwListModel data) => json.encode(data.toJson());

class PoQtyAmdInwListModel {
  bool? success;
  List<Result>? result;
  String? message;

  PoQtyAmdInwListModel({
    this.success,
    this.result,
    this.message
  });

  factory PoQtyAmdInwListModel.fromJson(Map<String, dynamic> json) => PoQtyAmdInwListModel(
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
  int? materialInwardMasId;
  String? inwardNo;
  int? purOrdMasid;
  int? materialInwardDetId;
  int? purOrdDetId;
  int? materialId;
  int? scaleId;
  String? materialName;
  String? scaleName;
  String? inwardDate;
  int? poQty;
  int? inwardQty;
  int? balanceQty;

  Result({
    this.materialInwardMasId,
    this.inwardNo,
    this.purOrdMasid,
    this.materialInwardDetId,
    this.purOrdDetId,
    this.materialId,
    this.scaleId,
    this.materialName,
    this.scaleName,
    this.inwardDate,
    this.poQty,
    this.inwardQty,
    this.balanceQty,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    materialInwardMasId: json["MaterialInwardMasID"],
    inwardNo: json["InwardNo"],
    purOrdMasid: json["PurOrdMasid"],
    materialInwardDetId: json["MaterialInwardDetID"],
    purOrdDetId: json["PurOrdDetId"],
    materialId: json["MaterialId"],
    scaleId: json["ScaleID"],
    materialName: json["MaterialName"],
    scaleName: json["ScaleName"],
    inwardDate: json["InwardDate"],
    poQty: json["POQty"],
    inwardQty: json["InwardQty"],
    balanceQty: json["BalanceQty"],
  );

  Map<String, dynamic> toJson() => {
    "MaterialInwardMasID": materialInwardMasId,
    "InwardNo": inwardNo,
    "PurOrdMasid": purOrdMasid,
    "MaterialInwardDetID": materialInwardDetId,
    "PurOrdDetId": purOrdDetId,
    "MaterialId": materialId,
    "ScaleID": scaleId,
    "MaterialName": materialName,
    "ScaleName": scaleName,
    "InwardDate": inwardDate,
    "POQty": poQty,
    "InwardQty": inwardQty,
    "BalanceQty": balanceQty,
  };
}
