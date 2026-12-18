import 'dart:convert';
import 'package:vrindhavanacore/controller/pendinglistcontroller.dart';
import 'package:vrindhavanacore/controller/reports_controller.dart';
import '../controller/logincontroller.dart';
import '../controller/projectcontroller.dart';
import '../controller/sitecontroller.dart';
import '../controller/subcontcontroller.dart';
import '../db_model/direct_bill_gst_calculation_model.dart';
import '../db_model/directbill_gen_itemlist_model.dart';
import '../db_services/direct_bill_itemlist_service.dart';
import '../home/menu/daily_entries/bill_generation_direct/bill_generationdirect_entry.dart';
import '../models/directbill_gener_saveapireq_model.dart';
import '../provider/directbill_generat_provider.dart';
import '../utilities/apiconstant.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'dailywrk_done_dpr_controller.dart';

class BillGenerationDirectController extends GetxController {
  final billentryDateController = TextEditingController();
  final billInvoiceDateController = TextEditingController();
  final billPaymentWkDateController = TextEditingController();

  final autoYearWiseNoController = TextEditingController();
  final DirectBillTypeText = TextEditingController();
  final FromdateController = TextEditingController();
  final TodateController = TextEditingController();
  final RemarksController = TextEditingController();
  final itemDescController = TextEditingController();
  final itemUnitController = TextEditingController();
  final itemQuantityController = TextEditingController();
  final itemRateController = TextEditingController();
  List<TextEditingController> itemlist_ListDescController = [];
  List<TextEditingController> itemlist_ListUnitsController = [];
  List<TextEditingController> itemlist_ListQtyController = [];
  List<TextEditingController> itemlist_ListRateController = [];
  List<TextEditingController> itemlist_ListAmtController = [];

  final billamount = TextEditingController();
  final Creditamt = TextEditingController();
  final CreditRemarksController = TextEditingController();
  final materialDebitamt = TextEditingController();
  final materialDebitRemarks = TextEditingController();

  final Debitamt = TextEditingController();
  final DebitRemarksController = TextEditingController();
  final tobededadv = TextEditingController();
  final Advded = TextEditingController();
  final Roundoff = TextEditingController();
  final netBillAmt = TextEditingController();
  final finalBillAmt = TextEditingController();
  final netpayamt = TextEditingController();
  final EntrylistFrDate = TextEditingController();
  final EntrylistToDate = TextEditingController();

  LoginController loginController = Get.put(LoginController());
  RxList main_entryList = [].obs;
  RxList bill_entryList = [].obs;
  RxList billDet_Calculation = [].obs;
  RxList bill_itemList = [].obs;
  RxList bill_editListApiDatas = [].obs;
  RxString directBillTypeID = "".obs;
  RxList reqDetIdNmrDet = [].obs;
  double baseNetPayAmt = 0.0;
  double totalNetBillamount = 0.0;
  double totalNetPayAmt = 0.0;
  String oldCreditValue = "0.0";
  String oldDebitValue = "0.0";
  bool isRestoring = false;
  String oldRoundOffValue = "0.0";
  String oldmatDebitValue = "0.0";
  RxBool isAdvanceReadOnly = true.obs;
  RxInt createdById = 0.obs;

  ProjectController projectController = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  SubcontractorController subcontractorController =
  Get.put(SubcontractorController());
  PendingListController pendingListController =
  Get.put(PendingListController());
  DailyWrkDone_DPR_Controller dailyWrkDone_DPR_Controller =
  Get.put(DailyWrkDone_DPR_Controller());
  ReportsController reportsController = Get.put(ReportsController());

  String to_be_dection_advance = "0";

  int workid = 0;

  RxString saveButton = RequestConstant.SUBMIT.obs;

  var directBillGen_ItemlistService = DirectBillGen_ItemlistService();

  var ItemListTableModel = DirectBillGenItemListTableModel();
  late List<DirectBillGenItemListTableModel> ItemListTableModelList =
  <DirectBillGenItemListTableModel>[];
  List ItemListTableModelReadList = <DirectBillGenItemListTableModel>[];
  RxList ItemGetTableListdata = [].obs;
  late List<DirectBillGenItemListTableModel> itemListUpdateModelList =
  <DirectBillGenItemListTableModel>[];
  late List<DirectBillGenItemListTableModel> deleteitemListModelList =
  <DirectBillGenItemListTableModel>[];

  var directBillTable = DirectBillGSTCalTable();
  late List<DirectBillGSTCalTable> directBillTableModelList =
  <DirectBillGSTCalTable>[];
  RxList<DirectBillGSTCalTable> directBillGen_ItemReadList =
      <DirectBillGSTCalTable>[].obs;
  late List<DirectBillGSTCalTable> updateBillGen_ItemReadList =
  <DirectBillGSTCalTable>[];
  List<TextEditingController> percentControllers = [];

  RxList<SubContractorWorkQtyDet> getDetList = <SubContractorWorkQtyDet>[].obs;
  RxList<SubContractorBillAddLessSetup> getDetAddLessList =
      <SubContractorBillAddLessSetup>[].obs;



  Future DirectBill_EntryList() async {
    bill_entryList.value = [];
    main_entryList.value = [];
    final value = await DirectBillGenerateProvider.getBillDirectEntry_List(
        EntrylistFrDate.text, EntrylistToDate.text);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          bill_entryList.value = value.result!;
          main_entryList.value = value.result!;
        } else {
          BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        }
      } else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  Future DirectBill_CalculationList({type}) async {
    billDet_Calculation.value=[];
    final value = await DirectBillGenerateProvider.getBillDirectCalculation_List(
      pId:projectController.selectedProjectId.value,
      siteId:siteController.selectedsiteId.value,
      subId:subcontractorController.selectedSubcontId.value,
      wrkOrdId:subcontractorController.selectedWorkOrderId.value,
      type: type,
    );
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          billDet_Calculation.value = value.result!;
          await DirectBillCal_itemlistTable_Delete();
          await directBillCalculationSave();
          await getDirectBillCalDatas();
          if (saveButton.value == RequestConstant.RESUBMIT ||
              saveButton.value == RequestConstant.VERIFY ||
              saveButton.value == RequestConstant.APPROVAL) {
            setBaseNetPay();
            await preloadEditAddLessData(
                bill_editListApiDatas[0].subContractorBillAddLessSetupS);
          }
        }
        // else {
        //   BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        // }
      }
      // else {
      //   BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      // }
    }
    else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  void setBaseNetPay() {

    double bill = double.tryParse(billamount.text) ?? 0;

    double credit = double.tryParse(Creditamt.text) ?? 0;

    double debit = double.tryParse(Debitamt.text) ?? 0;

    double matDebit = double.tryParse(materialDebitamt.text) ?? 0;

    double netBill =
        bill +
            credit -
            debit -
            matDebit;

    baseNetPayAmt = netBill;

    netBillAmt.text = netBill.toStringAsFixed(2);

    print("=== Base Net Bill : $baseNetPayAmt ===");
  }

  Future<String?> getNmrAdvance() async {
    final value = await DirectBillGenerateProvider.billadv_balance(
        projectController.selectedProjectId.value,
        subcontractorController.selectedSubcontId.value);
    if (value != null) {
      if (value["success"] == true) {
        if (value["result"].isNotEmpty) {
          to_be_dection_advance = value["result"]["AdvanceAmount"].toString();
          return to_be_dection_advance;
        }
        else {
          BaseUtitiles.showToast('No Data Found');
        }
      }
      // else {
      //   BaseUtitiles.showToast(value["message"] ?? 'Something went wrong..');
      // }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getWorkOrderList(name, type, toDate) async {
    bill_editListApiDatas.value.clear();
    final value = await DirectBillGenerateProvider.getWorkOrderList(
        projectController.selectedProjectId.value,
        siteController.selectedsiteId.value,
        subcontractorController.selectedSubcontId.value,
        subcontractorController.selectedWorkOrderId.value,
        type,
        toDate);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          await billgen_itemlistTable_Delete();
          ItemGetTableListdata.value.clear();

          await billgen_DeleteApiRows();

          bill_editListApiDatas.value = value.result!;

          await billgen_EditTable_SaveTable(name);

          await getItemlistTablesDatas();

        } else {
          BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
        }
      } else {
        BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
      }
    } else {
      BaseUtitiles.showToast("Something Went Wrong...");
    }
  }

  billgen_itemlistTable_Delete() async {
    await directBillGen_ItemlistService.DirectBillGen_ItemlistTable_delete();
  }

  billgen_DeleteApiRows() async {
    await directBillGen_ItemlistService.billgen_DeleteApiRows();
  }

  Future deleteByIditemlistTableable(
      DirectBillGenItemListTableModel data) async {
    print("Deleting ID = ${data.Id}");

    deleteitemListModelList.clear();
    ItemListTableModel = new DirectBillGenItemListTableModel();
    ItemListTableModel.Id = data.Id;
    ItemListTableModel.Name = data.Name;
    deleteitemListModelList.add(ItemListTableModel);
    await directBillGen_ItemlistService.DirectBillGen_ItemlistTable_deleteById(
        deleteitemListModelList);
  }

  billgen_itemlist_SaveTable() async {
    ItemListTableModelList.clear();
    ItemListTableModel = new DirectBillGenItemListTableModel();
    ItemListTableModel.reqDetId = 0;
    ItemListTableModel.workOrderDetId = 0;
    ItemListTableModel.Name = itemDescController.text;
    ItemListTableModel.unit = itemUnitController.text;
    ItemListTableModel.balanceBillQty = 0;
    ItemListTableModel.qty = double.parse(itemQuantityController.text);
    ItemListTableModel.rate = double.parse(itemRateController.text);
    ItemListTableModel.isApi  = 0;
    ItemListTableModel.amount =
        (ItemListTableModel.qty!) * (ItemListTableModel.rate!);
    ItemListTableModelList.add(ItemListTableModel);
    var savedatas =
    await directBillGen_ItemlistService.DirectBillGen_ItemlistTable_Save(
        ItemListTableModelList);
    return savedatas;
  }

  Future getItemlistTablesDatas() async {
    var datas = await directBillGen_ItemlistService
        .DirectBillGen_ItemlistTable_readAll();
    ItemListTableModelReadList = <DirectBillGenItemListTableModel>[];
    ItemListTableModelReadList.clear();
    ItemGetTableListdata.value.clear();
    datas.forEach((value) {
      ItemListTableModel = new DirectBillGenItemListTableModel();
      ItemListTextInitiate();
      ItemListTableModel.Id = value['id'];
      ItemListTableModel.reqDetId = value['reqDetId'];
      ItemListTableModel.workOrderDetId = value['workOrderDetId'];
      ItemListTableModel.Name = value['Name'];
      ItemListTableModel.unit = value['unit'];
      ItemListTableModel.qty = value['qty'];
      ItemListTableModel.balanceBillQty = value['balanceBillQty'];
      ItemListTableModel.rate = value['rate'];
      ItemListTableModel.amount = value['amount'];
      ItemListTableModel.isApi = value['isApi'];
      ItemListTableModelReadList.add(ItemListTableModel);
      ItemGetTableListdata.value = ItemListTableModelReadList;
    });
    setItemListListTextValue(ItemGetTableListdata.value);
  }

  ItemListTextInitiate() {
    itemlist_ListDescController.add(new TextEditingController());
    itemlist_ListUnitsController.add(new TextEditingController());
    itemlist_ListQtyController.add(new TextEditingController());
    itemlist_ListRateController.add(new TextEditingController());
    itemlist_ListAmtController.add(new TextEditingController());
  }

  setItemListListTextValue(vale) {
    int i = 0;
    vale.forEach((datas) {
      ItemListTextInitiate();
      itemlist_ListDescController[i].text = datas.Name.toString();
      itemlist_ListUnitsController[i].text = datas.unit.toString();
      itemlist_ListQtyController[i].text = datas.qty.toString();
      itemlist_ListRateController[i].text = datas.rate.toString();
      itemlist_ListAmtController[i].text = datas.amount.toString();
      i++;
    });
  }

  itemListclickChanged() {
    for (int i = 0; i < ItemGetTableListdata.length; i++) {
      final element = ItemGetTableListdata[i];

      final qty = double.tryParse(itemlist_ListQtyController[i].text) ?? 0;
      final rate = double.tryParse(itemlist_ListRateController[i].text) ?? 0;

      if (subcontractorController.selectedWorkOrderId.value != 0 &&
          qty > element.balanceBillQty) {
        itemlist_ListQtyController[i].text ="0.0";
        itemlist_ListAmtController[i].text ="0.0";
        BaseUtitiles.showToast(
          'Qty should not exceed the Bal Bill Qty',
        );

        return;
      }

      itemlist_ListAmtController[i].text = (qty * rate).toString();
    }

    updateItemlistTable();
  }

  updateItemlistTable() async {
    int i = 0;
    itemListUpdateModelList.clear();
    ItemGetTableListdata.forEach((element) {
      ItemListTableModel = DirectBillGenItemListTableModel();
      ItemListTableModel.Id = element.Id;
      ItemListTableModel.reqDetId = element.reqDetId;
      ItemListTableModel.workOrderDetId = element.workOrderDetId;
      ItemListTableModel.Name = element.Name;
      ItemListTableModel.balanceBillQty = element.balanceBillQty;
      ItemListTableModel.unit = itemlist_ListUnitsController[i].text;
      ItemListTableModel.isApi = element.isApi;
      ItemListTableModel.qty = double.parse(
          itemlist_ListQtyController[i].text != ""
              ? itemlist_ListQtyController[i].text
              : "0");
      ItemListTableModel.rate = double.parse(
          itemlist_ListRateController[i].text != ""
              ? itemlist_ListRateController[i].text
              : "0");
      ItemListTableModel.amount =
          ItemListTableModel.qty! * ItemListTableModel.rate!;
      itemListUpdateModelList.add(ItemListTableModel);
      i++;
    });
    await directBillGen_ItemlistService.DirectBillGen_ItemlistTable_Update(
        itemListUpdateModelList);
  }

  clearDatas() {
    to_be_dection_advance = "0";
    saveButton.value = RequestConstant.SUBMIT;
    workid = 0;
    projectController.projectname.text = "--Select--";
    projectController.selectedProjectId.value = 0;
    subcontractorController.Subcontractorname.text = "--Select--";
    subcontractorController.selectedSubcontId.value = 0;
    RemarksController.clear();
    billentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
    billPaymentWkDateController.text = BaseUtitiles.initiateCurrentDateFormat();
    billInvoiceDateController.text = BaseUtitiles.initiateCurrentDateFormat();
    FromdateController.text = BaseUtitiles.initiateCurrentDateFormat();
    TodateController.text = BaseUtitiles.initiateCurrentDateFormat();
    siteController.selectedsiteId = 0.obs;
    siteController.selectedsitedropdownName = "--Select--".obs;
    siteController.getSiteDropdownvalue.value.clear();
    siteController.Sitename.text = RequestConstant.SELECT;
    siteController.siteDropdownName.clear();
    DirectBillTypeText.text = "";
    directBillTypeID.value = "";
    billgen_itemlistTable_Delete();
    ItemGetTableListdata.value.clear();
    billamount.text = "0.0";
    Creditamt.text = "0.0";
    Debitamt.text = "0.0";
    CreditRemarksController.text = "-";
    DebitRemarksController.text = "-";
    Advded.text = "0.0";
    Roundoff.text = "0";
    netpayamt.text = "0.0";
    materialDebitamt.text = "0.0";
    tobededadv.text = to_be_dection_advance;
  }

  Future SaveButton_DeductionScreen(
      BuildContext context, int id, int workOrderId) async {
    getDetList.value.clear();
    await Future.delayed(const Duration(seconds: 0));
    String body = billDirectGenSaveApiReqToJson(BillDirectGenSaveApiReq(
      workId: id != 0 ? id : 0,
      workNo: autoYearWiseNoController.text,
      workDate: billentryDateController.text,
      entryType: "D",
      billType: directBillTypeID.value,
      projectId: projectController.selectedProjectId.value,
      siteId: siteController.selectedsiteId.value,
      subContId: subcontractorController.selectedSubcontId.value,
      workOrderId: workOrderId,
      // refWorkId: 0,
      fromDate: BaseUtitiles.initiateCurrentDateFormat(),
      toDate: BaseUtitiles.initiateCurrentDateFormat(),
      companyId: AppClient.isVrindhavana? reportsController.selectedCompanyId.value : null,
      billno: subcontractorController.InvoiceNo.text,
      remarks: RemarksController.text,
      rndOff: double.tryParse(Roundoff.text) ?? 0.0,
      billAmount: double.tryParse(billamount.text)?? 0.0,
      netBillAmount: double.tryParse(netBillAmt.text)?? 0.0,
      actAdvAmt: double.tryParse(tobededadv.text)?? 0.0,
      advAmt: double.tryParse(Advded.text)?? 0.0,
      netPayAmt: double.tryParse(netpayamt.text)?? 0.0,
      debitAmt: double.tryParse(Debitamt.text)?? 0.0,
      creditAmt: double.tryParse(Creditamt.text)?? 0.0,
      debitRemarks: DebitRemarksController.text,
      creditRemarks: CreditRemarksController.text,
      materialDebitRemarks: materialDebitRemarks.text,
      materialDebitAmount: double.tryParse(materialDebitamt.text)?? 0.0,
      finalBillAmount: double.tryParse(finalBillAmt.text)?? 0.0,
      penaltyAmount: 0,
      paymentDate: billPaymentWkDateController.text,
      partRateStatus: 0,
      createdBy:  saveButton.value == RequestConstant.SUBMIT?int.parse(loginController.EmpId()):createdById.value,
      // createdDt: BaseUtitiles().convertToUtcIso(billentryDateController.text),
      verifyStatus: saveButton.value == RequestConstant.VERIFY ||
          saveButton.value == RequestConstant.APPROVAL
          ? "Y"
          : "N",
      approveStatus: saveButton.value == RequestConstant.APPROVAL ? "Y" : "N",
      subContractorWorkQtyDetS: getNmrBillDet(id),
      subContractorBillAddLessSetupS:
      getNmrBillDetAddLess(id, autoYearWiseNoController.text),
    ));
    final decodedJson = jsonDecode(body);

    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    final prettyJson = encoder.convert(decodedJson);

    debugPrint(prettyJson, wrapWidth: 1024);

    final list = await DirectBillGenerateProvider.SaveSubContScreenEntryAPI(
        body, id, context);

    if (list != null) {
      if (list["success"] == true) {
        clearDatas();
        BaseUtitiles.showToast(list["message"]);
        if (saveButton.value == RequestConstant.VERIFY ||
            saveButton.value == RequestConstant.APPROVAL) {
          await pendingListController.getPendingList();
        } else {
          await DirectBill_EntryList();
          billgen_itemlistTable_Delete();
        }
        BaseUtitiles.popMultiple(context, count: 5);
      } else {
        BaseUtitiles.showToast(list["message"] ?? 'Something went wrong..');
        BaseUtitiles.popMultiple(context, count: 2);
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
      BaseUtitiles.popMultiple(context, count: 2);
    }
  }

  List<SubContractorWorkQtyDet>? getNmrBillDet(id) {
    getDetList.value.clear();
    ItemGetTableListdata.value.forEach((element) {
      var list = SubContractorWorkQtyDet(
        id: saveButton.value == RequestConstant.RESUBMIT ? element.reqDetId : 0,
        subContractorWorkQtyMasId: id != 0 ? id : 0,
        headItemid: 0,
        subItemid: 0,
        level3ItemId: 0,
        // refWorkDetId: 0,
        flatNo: "0",
        actualQty: 0,
        actualAmount: 0,
        itemDes: element.Name.toString(),
        unit: element.unit.toString(),
        qty: element.qty,
        rate: element.rate,
        amount: element.amount,
        balanceBillQty: 0,
        currentBillQty: 0,
        // balanceQty: 0,
        partRateStatus: 0,
        qtysClosed: "0",
        totalQty: 0,
        // workType: "D",
        workOrderDetId: element.workOrderDetId,
        siteId: siteController.selectedsiteId.value,
        boqCode: "0",
      );
      getDetList.value.add(list);
    });
    return getDetList.value;
  }

  List<SubContractorBillAddLessSetup>? getNmrBillDetAddLess(int id, workNo) {
    getDetAddLessList.value.clear();
    directBillGen_ItemReadList.value.forEach((element) {
      if (element.percentValue! > 0) {
        var list = SubContractorBillAddLessSetup(
          id: element.reqDetId,
          subContractorWorkQtyMasId: id,
          addLessId: element.addLessId,
          percentValue: element.percentValue,
          workNo: workNo,
          amount: element.amount,
        );
        getDetAddLessList.value.add(list);
      }
    });
    return getDetAddLessList.value;
  }

  void updateAdvanceReadOnly() {
    final amt = double.tryParse(tobededadv.text) ?? 0.0;
    isAdvanceReadOnly.value = amt <= 0;
  }

  Future<bool> deductionPaymentCalculation() async {
    await getItemlistTablesDatas();

    double advLimit = double.tryParse(tobededadv.text) ?? 0;
    double advDed = double.tryParse(Advded.text) ?? 0;

    if (advLimit < advDed) {
      BaseUtitiles.showToast("Please change the adv deduction amount");
      return false;
    }

    if (ItemGetTableListdata.value.isEmpty) return false;

    // Calculate Bill Amount
    double totalNetAmount = 0.0;

    for (var item in ItemGetTableListdata.value) {
      totalNetAmount += item.amount ?? 0;
    }

    billamount.text = totalNetAmount.toStringAsFixed(2);

    // Read values
    double bill = double.tryParse(billamount.text) ?? 0;
    double credit = double.tryParse(Creditamt.text) ?? 0;
    double debit = double.tryParse(Debitamt.text) ?? 0;
    double matDebit = double.tryParse(materialDebitamt.text) ?? 0;
    double adv = double.tryParse(Advded.text) ?? 0;
    String roundText = Roundoff.text.trim();

    double round =
    (roundText.isEmpty || roundText == "-")
        ? 0
        : double.tryParse(roundText) ?? 0;
    // Calculate Net Bill Amount (Base Amount)
    double netBillAmount = bill + credit - debit - matDebit;

    // Update Net Bill Text
    netBillAmt.text = netBillAmount.toStringAsFixed(2);

    // Recalculate Add/Less Amounts using Net Bill Amount
    recalculateAddLessAmounts();

    // Calculate updated Add/Less totals
    double netAddLessTotal = 0.0;
    double finalAddLessTotal = 0.0;

    for (var item in directBillGen_ItemReadList) {
      double amt = item.amount ?? 0;

      netAddLessTotal += amt;

      if (item.addLessType == "+") {
        finalAddLessTotal += amt;
      }
    }

    // Net Pay
    double netAmount =
        netBillAmount -
            adv +
            round +
            netAddLessTotal;

    // Final Bill
    double finalBillAmount =
        netBillAmount +
            round +
            finalAddLessTotal;

    // Validation
    if (netAmount < 0) {
      BaseUtitiles.showToast(
          "Net Pay Amount cannot be negative.");
      return false;
    }

    // Update UI
    netpayamt.text = netAmount.toStringAsFixed(2);
    finalBillAmt.text = finalBillAmount.toStringAsFixed(2);

    directBillGen_ItemReadList.refresh();

    await saveUpdatedCalcData();

    return true;
  }
  // ADD THIS

  bool calculateAndUpdate(
      int addLessId,
      double percent,
      ) {
    final item = directBillGen_ItemReadList.firstWhereOrNull(
          (e) => e.addLessId == addLessId,
    );

    if (item == null) return false;

    // OLD VALUES
    double oldPercent = item.percentValue ?? 0.0;

    double oldAmount = item.amount ?? 0.0;

    // NEW AMOUNT
    double netBill =
        double.tryParse(netBillAmt.text) ?? 0;

    double amt = (netBill * percent) / 100;

    double newAmount;

    if (amt == 0) {
      newAmount = 0.0;
    } else {
      newAmount = item.addLessType == "-" ? -amt : amt;
    }

    item.percentValue = percent;
    item.amount = newAmount;

    // TEMP TOTAL
    double netAddLessTotal = 0.0;
    double finalAddLessTotal = 0.0;

    for (var e in directBillGen_ItemReadList) {
      double amt = e.amount ?? 0;

      // Net Bill includes both + and -
      netAddLessTotal += amt;

      // Final Bill includes only +
      if (e.addLessType == "+") {
        finalAddLessTotal += amt;
      }
    }
    double bill = double.tryParse(billamount.text) ?? 0;

    double matDebitAmt = double.tryParse(materialDebitamt.text) ?? 0;

    double credit = double.tryParse(Creditamt.text) ?? 0;

    double debit = double.tryParse(Debitamt.text) ?? 0;

    double adv = double.tryParse(Advded.text) ?? 0;

    String roundText = Roundoff.text.trim();

    double round =
    (roundText.isEmpty || roundText == "-")
        ? 0
        : double.tryParse(roundText) ?? 0;
    double netAmount = bill + credit - debit - adv - matDebitAmt + round + netAddLessTotal;

    double finalAmount  = bill + credit - debit - adv - matDebitAmt + round + finalAddLessTotal;

    // NEGATIVE VALIDATION
    if (netAmount < 0) {
      BaseUtitiles.showToast(
        "Net Pay Amount cannot be negative. "
            "Please reduce the deductions "
            "or add-less percentages.",
      );

      // RESTORE OLD VALUES
      item.percentValue = oldPercent;
      item.amount = oldAmount;

      directBillGen_ItemReadList.refresh();

      return false;
    }

    netpayamt.text = netAmount.toStringAsFixed(2);
    finalBillAmt.text = finalAmount.toStringAsFixed(2);

    directBillGen_ItemReadList.refresh();

    update();

    return true;
  }

  void recalculateAddLessAmounts() {
    double netBill = double.tryParse(netBillAmt.text) ?? 0;

    for (var item in directBillGen_ItemReadList) {
      double percent = item.percentValue ?? 0.0;

      double amount = (netBill * percent) / 100;

      if (amount == 0) {
        item.amount = 0.0;
      } else {
        item.amount =
        item.addLessType == "-" ? -amount : amount;
      }
    }

    directBillGen_ItemReadList.refresh();
  }

  void updateNetPay() {
    double bill = double.tryParse(billamount.text) ?? 0;
    double matDebit = double.tryParse(materialDebitamt.text) ?? 0;
    double credit = double.tryParse(Creditamt.text) ?? 0;
    double debit = double.tryParse(Debitamt.text) ?? 0;
    double adv = double.tryParse(Advded.text) ?? 0;
    String roundText = Roundoff.text.trim();

    double round =
    (roundText.isEmpty || roundText == "-")
        ? 0
        : double.tryParse(roundText) ?? 0;
    double addLessTotal = totalAddLess;

    double netAmount = bill + credit - debit - adv - matDebit + round + addLessTotal;

    netpayamt.text = netAmount.toStringAsFixed(2);
  }

// ADD THIS
  Future<void> saveUpdatedCalcData() async {
    await updateDirectBillCalDatas();
  }

// ADD THIS
  double get totalAddLess {
    return directBillGen_ItemReadList.fold(
      0.0,
          (sum, item) => sum + (item.amount ?? 0.0),
    );
  }

  Future<void> directBillCalculationSave() async {
    directBillTableModelList = [];

    for (final element in billDet_Calculation.value) {
      final directBillTable = DirectBillGSTCalTable();

      directBillTable.reqDetId = 0;
      directBillTable.addLessId = element.id;
      directBillTable.percentValue = element.percentage.value;
      directBillTable.amount = 0.0;
      directBillTable.addLessName = element.addLessName;
      directBillTable.addLessType = element.addLessType;

      directBillTableModelList.add(directBillTable);
    }

    await directBillGen_ItemlistService
        .DirectBillGST_ItemTable_Save(directBillTableModelList);
  }

  Future getDirectBillCalDatas() async {
    var datas = await directBillGen_ItemlistService
        .DirectBillGST_ItemlistTable_readAll();
    directBillGen_ItemReadList.value = <DirectBillGSTCalTable>[];
    directBillGen_ItemReadList.clear();
    datas.forEach((value) {
      directBillTable = DirectBillGSTCalTable();
      directBillTable.reqDetId = value['reqDetId'];
      directBillTable.addLessId = value['addLessId'];
      directBillTable.percentValue = value['percentValue'];
      directBillTable.amount = value['amount'];
      directBillTable.addLessName = value['addLessName'];
      directBillTable.addLessType = value['addLessType'];
      directBillGen_ItemReadList.add(directBillTable);
    });
    initPercentControllers();
  }

  updateDirectBillCalDatas() async {
    int i = 0;
    updateBillGen_ItemReadList.clear();
    directBillGen_ItemReadList.forEach((element) {
      directBillTable = DirectBillGSTCalTable();
      directBillTable.reqDetId = element.reqDetId;
      directBillTable.addLessId = element.addLessId;
      directBillTable.percentValue = element.percentValue;
      directBillTable.amount = element.amount;
      directBillTable.addLessName = element.addLessName;
      directBillTable.addLessType = element.addLessType;
      updateBillGen_ItemReadList.add(directBillTable);
      i++;
    });
    await directBillGen_ItemlistService.DirectBillGST_ItemlistTable_Update(
        updateBillGen_ItemReadList);
  }

  DirectBillCal_itemlistTable_Delete() async {
    await directBillGen_ItemlistService.DirectBillGST_ItemlistTable_delete();
  }

  Future<void> preloadEditAddLessData(List<dynamic> editAddLessList) async {
    // First load local DB rows
    await getDirectBillCalDatas();

    // Update local rows with edit API values
    for (var editItem in editAddLessList) {
      int index = directBillGen_ItemReadList.indexWhere(
            (e) => e.addLessId == editItem.addLessId,
      );

      if (index != -1) {
        directBillGen_ItemReadList[index].reqDetId = editItem.id;

        directBillGen_ItemReadList[index].percentValue =
            (editItem.percentValue ?? 0).toDouble();

        directBillGen_ItemReadList[index].amount =
            (editItem.amount ?? 0).toDouble();

        // Update controller text also
        percentControllers[index].text = (editItem.percentValue ?? 0) == 0
            ? ''
            : editItem.percentValue.toString();
      }
    }

    // Refresh UI
    directBillGen_ItemReadList.refresh();

    // Recalculate total/netpay
    updateNetPay();
  }

  void initPercentControllers() {
    percentControllers.clear();
    for (var item in directBillGen_ItemReadList) {
      percentControllers.add(
        TextEditingController(
          text: (item.percentValue ?? 0.0) == 0.0
              ? ''
              : item.percentValue.toString(),
        ),
      );
    }
  }

  Future directBillEntryList_EditApi(int workid, String MenuName, BuildContext context, Url,bool checksts) async {
    bill_editListApiDatas.value = [];
    await ClickUtils.run(() async {
      final value =
      await DirectBillGenerateProvider.directBill_entryList_editAPI(workid,checksts);
      if (value != null) {
        if (value.success == true) {
          bill_editListApiDatas.value = [value.result];
          if (bill_editListApiDatas.isNotEmpty) {
            if (Url == "Verify") {
              saveButton.value = RequestConstant.VERIFY;
            } else if (Url == "Approve") {
              saveButton.value = RequestConstant.APPROVAL;
            } else {
              saveButton.value = RequestConstant.RESUBMIT;
            }
            await billgen_DeleteApiRows();
            await billgen_EditTable_SaveTable("");
            await getItemlistTablesDatas();
            await Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => Bill_Generation_EntryScreen(heading: MenuName,)),
            );
          } else {
            BaseUtitiles.showToast(RequestConstant.NORECORD_FOUND);
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast("Something Went Wrong...");
      }
    });
  }

  Future<bool> EntryList_DeleteApi(int WorkId,status) async {
    return DirectBillGenerateProvider.entryList_deleteAPI(WorkId,status);
  }

  billgen_EditTable_SaveTable(name) async {
    ItemListTableModelList.clear();
    bill_editListApiDatas.value.forEach((element) {
      if (name == "ItemListDet") {
        ItemListTableModel = DirectBillGenItemListTableModel();
        ItemListTableModel.Name = element.itemDesc.toString();
        ItemListTableModel.workOrderDetId = element.workOrderDetId;
        ItemListTableModel.unit = element.unit.toString();
        ItemListTableModel.qty = 0;
        ItemListTableModel.balanceBillQty = element.balanceBillQty;
        ItemListTableModel.rate = element.rate;
        ItemListTableModel.amount = 0;
        ItemListTableModel.isApi  = 1;
        ItemListTableModelList.add(ItemListTableModel);
      } else {
        element.subContractorWorkQtyDetS!.forEach((value) {
          ItemListTableModel = DirectBillGenItemListTableModel();
          ItemListTableModel.reqDetId = value.reqDetId;
          ItemListTableModel.workOrderDetId = value.workOrderDetId;
          ItemListTableModel.Name = value.itemDesc.toString();
          ItemListTableModel.unit = value.unit.toString();
          ItemListTableModel.qty = value.qty;
          ItemListTableModel.balanceBillQty = value.balbillqty;
          ItemListTableModel.rate = value.rate;
          ItemListTableModel.amount = value.amount;
          ItemListTableModel.isApi = 1;
          ItemListTableModelList.add(ItemListTableModel);
        });
      }
    });

    var savedatas =
    await directBillGen_ItemlistService.DirectBillGen_ItemlistTable_Save(
        ItemListTableModelList);
    return savedatas;
  }

  Future DeleteAlert(BuildContext context, int index,status ) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Alert!'),
        content: Text('Do you want to Delete?'),
        actions: [
          Container(
            margin: EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel",
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  ),
                  VerticalDivider(
                    color: Colors.grey.shade400, //color of divider
                    width: 5, //width space of divider
                    thickness: 2, //thickness of divier line
                    indent: 15, //Spacing at the top of divider.
                    endIndent: 15, //Spacing at the bottom of divider.
                  ),
                  Expanded(
                    child: TextButton(
                        onPressed: () async {
                          bool result = await EntryList_DeleteApi(
                              bill_entryList[index].id,status);
                          if (result) {
                            bill_entryList.removeAt(index);
                            Navigator.of(context).pop();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text("Delete",
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: RequestConstant.Lable_Font_SIZE))),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}
