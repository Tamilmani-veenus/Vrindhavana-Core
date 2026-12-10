// To parse this JSON data, do
//
//     final poQtyAmdModel = poQtyAmdModelFromJson(jsonString);

import 'dart:convert';

PoQtyAmdModel poQtyAmdModelFromJson(String str) => PoQtyAmdModel.fromJson(json.decode(str));

String poQtyAmdModelToJson(PoQtyAmdModel data) => json.encode(data.toJson());

class PoQtyAmdModel {
  bool? success;
  List<Result>? result;
  String? message;

  PoQtyAmdModel({
    this.success,
    this.result,
    this.message
  });

  factory PoQtyAmdModel.fromJson(Map<String, dynamic> json) => PoQtyAmdModel(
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
  String? purOrdAmdNo;
  int? amdId;
  String? purOrdAmdDate;
  int? purOrdMasId;
  String? purchaseOrdNo;
  String? projectName;
  String? siteName;
  String? supplierName;
  int? projectId;
  int? siteId;
  double? totalAmount;
  int? workOrdMasId;
  String? amdType;
  String? inwardType;
  int? quoteId;
  String? poType;
  dynamic remarks;
  int? createdBy;
  String? preparedByName;
  int? inwardId;
  String? appStatus;
  String? poDate;

  Result({
    this.purOrdAmdNo,
    this.amdId,
    this.purOrdAmdDate,
    this.purOrdMasId,
    this.purchaseOrdNo,
    this.projectName,
    this.siteName,
    this.supplierName,
    this.projectId,
    this.siteId,
    this.totalAmount,
    this.workOrdMasId,
    this.amdType,
    this.inwardType,
    this.quoteId,
    this.poType,
    this.remarks,
    this.createdBy,
    this.preparedByName,
    this.inwardId,
    this.appStatus,
    this.poDate,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    purOrdAmdNo: json["pur_ordAmd_No"],
    amdId: json["AmdId"],
    purOrdAmdDate: json["pur_ordAmd_date"],
    purOrdMasId: json["PurOrdMasID"],
    purchaseOrdNo: json["PurchaseOrdNo"],
    projectName: json["ProjectName"],
    siteName: json["SiteName"],
    supplierName: json["SupplierName"],
    projectId: json["ProjectID"],
    siteId: json["SiteID"],
    totalAmount: json["TotalAmount"],
    workOrdMasId: json["WorkOrdMasId"],
    amdType: json["AmdType"],
    inwardType: json["InwardType"],
    quoteId: json["QuoteId"],
    poType: json["POType"],
    remarks: json["remarks"],
    createdBy: json["CreatedBy"],
    preparedByName: json["PreparedByName"],
    inwardId: json["inward_id"],
    appStatus: json["App_status"],
    poDate: json["PODate"],
  );

  Map<String, dynamic> toJson() => {
    "pur_ordAmd_No": purOrdAmdNo,
    "AmdId": amdId,
    "pur_ordAmd_date": purOrdAmdDate,
    "PurOrdMasID": purOrdMasId,
    "PurchaseOrdNo": purchaseOrdNo,
    "ProjectName": projectName,
    "SiteName": siteName,
    "SupplierName": supplierName,
    "ProjectID": projectId,
    "SiteID": siteId,
    "TotalAmount": totalAmount,
    "WorkOrdMasId": workOrdMasId,
    "AmdType": amdType,
    "InwardType": inwardType,
    "QuoteId": quoteId,
    "POType": poType,
    "remarks": remarks,
    "CreatedBy": createdBy,
    "PreparedByName": preparedByName,
    "inward_id": inwardId,
    "App_status": appStatus,
    "PODate": poDate,
  };
}
