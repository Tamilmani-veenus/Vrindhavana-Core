// To parse this JSON data, do
//
//     final poQtyAmdSaveModel = poQtyAmdSaveModelFromJson(jsonString);

import 'dart:convert';

PoQtyAmdSaveModel poQtyAmdSaveModelFromJson(String str) => PoQtyAmdSaveModel.fromJson(json.decode(str));

String poQtyAmdSaveModelToJson(PoQtyAmdSaveModel data) => json.encode(data.toJson());

class PoQtyAmdSaveModel {
  int? id;
  String? amdNo;
  String? amdDate;
  String? amdType;
  String? inwardType;
  int? projectId;
  int? siteId;
  int? purOrdMasId;
  int? workOrdMasId;
  int? inwardId;
  double? totalAmount;
  String? remarks;
  int? createdBy;
  String? createdDt;
  int? approveBy;
  String? amdStatus;
  String? approveDate;
  List<MaterialPurOrdAmdDetLink>? materialPurOrdAmdDetLink;

  PoQtyAmdSaveModel({
    this.id,
    this.amdNo,
    this.amdDate,
    this.amdType,
    this.inwardType,
    this.projectId,
    this.siteId,
    this.purOrdMasId,
    this.workOrdMasId,
    this.inwardId,
    this.totalAmount,
    this.remarks,
    this.createdBy,
    this.createdDt,
    this.approveBy,
    this.amdStatus,
    this.approveDate,
    this.materialPurOrdAmdDetLink,
  });

  factory PoQtyAmdSaveModel.fromJson(Map<String, dynamic> json) => PoQtyAmdSaveModel(
    id: json["id"],
    amdNo: json["amdNo"],
    amdDate: json["amdDate"],
    amdType: json["amdType"],
    inwardType: json["inwardType"],
    projectId: json["projectID"],
    siteId: json["siteID"],
    purOrdMasId: json["purOrdMasId"],
    workOrdMasId: json["workOrdMasId"],
    inwardId: json["inwardId"],
    totalAmount: json["totalAmount"],
    remarks: json["remarks"],
    createdBy: json["createdBy"],
    createdDt: json["createdDt"],
    approveBy: json["approveBy"],
    amdStatus: json["amdStatus"],
    approveDate: json["approveDate"],
    materialPurOrdAmdDetLink: json["materialPurOrdAmdDetLink"] == null ? [] : List<MaterialPurOrdAmdDetLink>.from(json["materialPurOrdAmdDetLink"]!.map((x) => MaterialPurOrdAmdDetLink.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "amdNo": amdNo,
    "amdDate": amdDate,
    "amdType": amdType,
    "inwardType": inwardType,
    "projectID": projectId,
    "siteID": siteId,
    "purOrdMasId": purOrdMasId,
    "workOrdMasId": workOrdMasId,
    "inwardId": inwardId,
    "totalAmount": totalAmount,
    "remarks": remarks,
    "createdBy": createdBy,
    "createdDt": createdDt,
    "approveBy": approveBy,
    "amdStatus": amdStatus,
    "approveDate": approveDate,
    "materialPurOrdAmdDetLink": materialPurOrdAmdDetLink == null ? [] : List<dynamic>.from(materialPurOrdAmdDetLink!.map((x) => x.toJson())),
  };
}

class MaterialPurOrdAmdDetLink {
  int? id;
  int? materialPurOrdAmdMasId;
  int? purOrdDetId;
  int? workOrdDetId;
  int? materialId;
  int? scaleId;
  double? addQty;
  double? lessQty;
  double? rate;
  double? sgstPercentage;
  double? cgstPercentage;
  double? igstPercentage;
  double? discntPercentage;
  bool? gstRevised;

  MaterialPurOrdAmdDetLink({
    this.id,
    this.materialPurOrdAmdMasId,
    this.purOrdDetId,
    this.workOrdDetId,
    this.materialId,
    this.scaleId,
    this.addQty,
    this.lessQty,
    this.rate,
    this.sgstPercentage,
    this.cgstPercentage,
    this.igstPercentage,
    this.discntPercentage,
    this.gstRevised,
  });

  factory MaterialPurOrdAmdDetLink.fromJson(Map<String, dynamic> json) => MaterialPurOrdAmdDetLink(
    id: json["id"],
    materialPurOrdAmdMasId: json["materialPurOrdAmdMasID"],
    purOrdDetId: json["purOrdDetId"],
    workOrdDetId: json["workOrdDetId"],
    materialId: json["materialID"],
    scaleId: json["scaleID"],
    addQty: json["addQty"],
    lessQty: json["lessQty"],
    rate: json["rate"],
    sgstPercentage: json["sgstPercentage"],
    cgstPercentage: json["cgstPercentage"],
    igstPercentage: json["igstPercentage"],
    discntPercentage: json["discntPercentage"],
    gstRevised: json["gstRevised"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "materialPurOrdAmdMasID": materialPurOrdAmdMasId,
    "purOrdDetId": purOrdDetId,
    "workOrdDetId": workOrdDetId,
    "materialID": materialId,
    "scaleID": scaleId,
    "addQty": addQty,
    "lessQty": lessQty,
    "rate": rate,
    "sgstPercentage": sgstPercentage,
    "cgstPercentage": cgstPercentage,
    "igstPercentage": igstPercentage,
    "discntPercentage": discntPercentage,
    "gstRevised": gstRevised,
  };
}
