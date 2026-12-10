class DirectBillGenItemListTableModel{
  int? Id;
  int? workOrderDetId;
  String? Name;
  String? unit;
  double? qty;
  double? balanceBillQty;
  double? rate;
  double? amount;
  int? reqDetId;
  int? isApi ;

  DirectBillGenItemListTableMap() {
    var mapping = Map<String, dynamic>();
     mapping['id'] = Id != null ? Id : null;
     mapping['workOrderDetId'] = workOrderDetId != null ? workOrderDetId : null;
    mapping['Name'] = Name != null ? Name : null;
    mapping['unit'] = unit != null ? unit : null;
    mapping['qty'] = qty != null ? qty : null;
    mapping['balanceBillQty'] = balanceBillQty != null ? balanceBillQty : null;
    mapping['rate'] = rate != null ? rate : null;
    mapping['amount'] = amount != null ? amount : null;
    mapping['reqDetId'] = reqDetId != null ? reqDetId : null;
    mapping['isApi'] = isApi;
    return mapping;
  }
}