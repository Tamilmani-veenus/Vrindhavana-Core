// To parse this JSON data, do
//
//     final workOrdDirectSaveModel = workOrdDirectSaveModelFromJson(jsonString);

import 'dart:convert';

WorkOrdDirectSaveModel workOrdDirectSaveModelFromJson(String str) => WorkOrdDirectSaveModel.fromJson(json.decode(str));

String workOrdDirectSaveModelToJson(WorkOrdDirectSaveModel data) => json.encode(data.toJson());

class WorkOrdDirectSaveModel {
  int? id;
  String? workOrderNo;
  String? entryDate;
  String? entryType;
  int? projectId;
  int? siteId;
  int? subContractorId;
  double? roundOff;
  double? workOrderAmount;
  double? netAmount;
  String? remarks;
  String? termsCondition;
  String? workStatus;
  String? mailStatus;
  String? downloadStatus;
  String? active;
  int? createdBy;
  // String? createdDt;
  int? verifyBy;
  String? verifyStatus;
  String? verifyDt;
  int? approvedBy;
  String? approveStatus;
  String? approveDt;
  String? projectName;
  String? siteName;
  String? createdName;
  String? verifyName;
  String? approveName;
  String? subContractorName;
  String? headItemName;
  String? subHeadItemName;
  String? level3ItemName;
  String? entryTypeName;
  int? companyId;
  List<SubcontractWorkOrderDetlink>? subcontractWorkOrderDetlink;
  List<SubcontractWorkOrderAddLessSetuplink>? subcontractWorkOrderAddLessSetuplink;

  WorkOrdDirectSaveModel({
    this.id,
    this.workOrderNo,
    this.entryDate,
    this.entryType,
    this.projectId,
    this.siteId,
    this.subContractorId,
    this.roundOff,
    this.workOrderAmount,
    this.netAmount,
    this.remarks,
    this.termsCondition,
    this.workStatus,
    this.mailStatus,
    this.downloadStatus,
    this.active,
    this.createdBy,
    // this.createdDt,
    this.verifyBy,
    this.verifyStatus,
    this.verifyDt,
    this.approvedBy,
    this.approveStatus,
    this.approveDt,
    this.projectName,
    this.siteName,
    this.createdName,
    this.verifyName,
    this.approveName,
    this.subContractorName,
    this.headItemName,
    this.subHeadItemName,
    this.level3ItemName,
    this.entryTypeName,
    this.companyId,
    this.subcontractWorkOrderDetlink,
    this.subcontractWorkOrderAddLessSetuplink,
  });

  factory WorkOrdDirectSaveModel.fromJson(Map<String, dynamic> json) => WorkOrdDirectSaveModel(
    id: json["id"],
    workOrderNo: json["workOrderNo"],
    entryDate: json["entryDate"],
    entryType: json["entryType"],
    projectId: json["projectId"],
    siteId: json["siteId"],
    subContractorId: json["subContractorId"],
    roundOff: json["roundOff"],
    workOrderAmount: json["workOrderAmount"],
    netAmount: json["netAmount"],
    remarks: json["remarks"],
    termsCondition: json["termsCondition"],
    workStatus: json["workStatus"],
    mailStatus: json["mailStatus"],
    downloadStatus: json["downloadStatus"],
    active: json["active"],
    createdBy: json["createdBy"],
    // createdDt: json["createdDt"],
    verifyBy: json["verifyBy"],
    verifyStatus: json["verifyStatus"],
    verifyDt: json["verifyDt"],
    approvedBy: json["approvedBy"],
    approveStatus: json["approveStatus"],
    approveDt: json["approveDt"],
    projectName: json["projectName"],
    siteName: json["siteName"],
    createdName: json["createdName"],
    verifyName: json["verifyName"],
    approveName: json["approveName"],
    subContractorName: json["subContractorName"],
    headItemName: json["headItemName"],
    subHeadItemName: json["subHeadItemName"],
    level3ItemName: json["level3ItemName"],
    entryTypeName: json["entryTypeName"],
    companyId: json["companyId"],
    subcontractWorkOrderDetlink: List<SubcontractWorkOrderDetlink>.from(json["subcontractWorkOrderDetlink"].map((x) => SubcontractWorkOrderDetlink.fromJson(x))),
    subcontractWorkOrderAddLessSetuplink: List<SubcontractWorkOrderAddLessSetuplink>.from(json["subcontractWorkOrderAddLessSetuplink"].map((x) => SubcontractWorkOrderAddLessSetuplink.fromJson(x))),
  );

  Map<String, dynamic> toJson() {
    final data = {
      "id": id,
      "workOrderNo": workOrderNo,
      "entryDate": entryDate,
      "entryType": entryType,
      "projectId": projectId,
      "siteId": siteId,
      "subContractorId": subContractorId,
      "roundOff": roundOff,
      "workOrderAmount": workOrderAmount,
      "netAmount": netAmount,
      "remarks": remarks,
      "termsCondition": termsCondition,
      "workStatus": workStatus,
      "mailStatus": mailStatus,
      "downloadStatus": downloadStatus,
      "active": active,
      "createdBy": createdBy,
      // "createdDt": createdDt,
      "verifyBy": verifyBy,
      "verifyStatus": verifyStatus,
      "verifyDt": verifyDt,
      "approvedBy": approvedBy,
      "approveStatus": approveStatus,
      "approveDt": approveDt,
      "projectName": projectName,
      "siteName": siteName,
      "createdName": createdName,
      "verifyName": verifyName,
      "approveName": approveName,
      "subContractorName": subContractorName,
      "headItemName": headItemName,
      "subHeadItemName": subHeadItemName,
      "level3ItemName": level3ItemName,
      "entryTypeName": entryTypeName,
      "companyId": companyId,
      if (subcontractWorkOrderDetlink != null)
        "subcontractWorkOrderDetlink":
        subcontractWorkOrderDetlink!.map((x) => x.toJson()).toList(),

      if (subcontractWorkOrderAddLessSetuplink != null)
        "subcontractWorkOrderAddLessSetuplink":
        subcontractWorkOrderAddLessSetuplink!.map((x) => x.toJson()).toList(),    };
    data.removeWhere((key, value) => value == null);
    return data;
  }
}

class SubcontractWorkOrderAddLessSetuplink {
  int? id;
  int? subcontractWorkOrderMasId;
  String? workOrderNo;
  int? addLessId;
  double? percentValue;
  double? amount;

  SubcontractWorkOrderAddLessSetuplink({
    this.id,
    this.subcontractWorkOrderMasId,
    this.workOrderNo,
    this.addLessId,
    this.percentValue,
    this.amount,
  });

  factory SubcontractWorkOrderAddLessSetuplink.fromJson(Map<String, dynamic> json) => SubcontractWorkOrderAddLessSetuplink(
    id: json["id"],
    subcontractWorkOrderMasId: json["subcontractWorkOrderMasId"],
    workOrderNo: json["workOrderNo"],
    addLessId: json["addLessId"],
    percentValue: json["percentValue"],
    amount: json["amount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "subcontractWorkOrderMasId": subcontractWorkOrderMasId,
    "workOrderNo": workOrderNo,
    "addLessId": addLessId,
    "percentValue": percentValue,
    "amount": amount,
  };
}

class SubcontractWorkOrderDetlink {
  int? id;
  int? subcontractWorkOrderMasId;
  int? siteId;
  int? headItemId;
  int? subItemId;
  int? level3ItemId;
  String? boqCode;
  String? itemDes;
  double? qty;
  String? unit;
  double? rate;
  double? oldRate;
  double? amount;
  String? workRemarks;
  bool? workOrderStatus;

  SubcontractWorkOrderDetlink({
    this.id,
    this.subcontractWorkOrderMasId,
    this.siteId,
    this.headItemId,
    this.subItemId,
    this.level3ItemId,
    this.boqCode,
    this.itemDes,
    this.qty,
    this.unit,
    this.rate,
    this.oldRate,
    this.amount,
    this.workRemarks,
    this.workOrderStatus,
  });

  factory SubcontractWorkOrderDetlink.fromJson(Map<String, dynamic> json) => SubcontractWorkOrderDetlink(
    id: json["id"],
    subcontractWorkOrderMasId: json["subcontractWorkOrderMasId"],
    siteId: json["siteId"],
    headItemId: json["headItemId"],
    subItemId: json["subItemId"],
    level3ItemId: json["level3ItemId"],
    boqCode: json["boqCode"],
    itemDes: json["itemDescription"],
    qty: json["qty"],
    unit: json["unit"],
    rate: json["rate"],
    oldRate: json["oldRate"],
    amount: json["amount"],
    workRemarks: json["workRemarks"],
    workOrderStatus: json["workOrderStatus"],
  );

  Map<String, dynamic> toJson() {
  final data = {
    "id": id,
    "subcontractWorkOrderMasId": subcontractWorkOrderMasId,
    "siteId": siteId,
    "headItemId": headItemId,
    "subItemId": subItemId,
    "level3ItemId": level3ItemId,
    "boqCode": boqCode,
    "itemDescription": itemDes,
    "qty": qty,
    "unit": unit,
    "rate": rate,
    "oldRate": oldRate,
    "amount": amount,
    "workRemarks": workRemarks,
    "workOrderStatus": workOrderStatus,
  };
  data.removeWhere((key, value) => value == null);
  return data;
  }
}
