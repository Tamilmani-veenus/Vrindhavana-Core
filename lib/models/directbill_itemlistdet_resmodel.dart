import 'dart:convert';

BillDirectWorkOrdDet billDirectWorkOrdDetFromJson(String str) => BillDirectWorkOrdDet.fromJson(json.decode(str));

String billDirectWorkOrdDetToJson(BillDirectWorkOrdDet data) => json.encode(data.toJson());

class BillDirectWorkOrdDet {
  bool? success;
  List<Result>? result;
  String? message;

  BillDirectWorkOrdDet({
    this.success,
    this.result,
    this.message,
  });

  factory BillDirectWorkOrdDet.fromJson(Map<String, dynamic> json) => BillDirectWorkOrdDet(
      success: json["success"],
      result: json["result"]==null?[]:List<Result>.from(json["result"].map((x) => Result.fromJson(x))),
      message: json["message"]
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "result": result==null?[]:List<dynamic>.from(result!.map((x) => x.toJson())),
    "message": message
  };
}

class Result {
  String? itemDesc;
  int? workOrderDetId;
  String? unit;
  double? qty;
  double? rate;
  double? amount;
  double? balanceBillQty;

  Result({
    this.itemDesc,
    this.unit,
    this.workOrderDetId,
    this.qty,
    this.rate,
    this.amount,
    this.balanceBillQty,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    itemDesc: json["itemDescription"],
    workOrderDetId: json["WorkOrderDetId"],
    unit: json["unit"],
    qty: json["qty"] ?? json["BilledQty"],
    rate: json["rate"],
    amount: json["amount"],
    balanceBillQty: json["BalanceBillQty"]
  );

  Map<String, dynamic> toJson() => {
    "itemDescription": itemDesc,
    "WorkOrderDetId": workOrderDetId,
    "unit": unit,
    "qty": qty,
    "rate": rate,
    "amount": amount,
    "BalanceBillQty": balanceBillQty
  };
}