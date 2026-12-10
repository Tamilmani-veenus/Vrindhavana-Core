import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vrindhavanacore/controller/pendinglistcontroller.dart';
import 'package:vrindhavanacore/provider/pendinglist_provider.dart';
import '../home/pending_list/poQtyAmdApproval.dart';
import '../models/poQtyAmdSaveModel.dart';
import '../utilities/baseutitiles.dart';
import '../utilities/requestconstant.dart';

class PoQtyAmdController extends GetxController{

  PendingListController pendingListController = Get.put(PendingListController());

  final amdNoController = TextEditingController();
  final amdTypeController = TextEditingController();
  final amdDateControlelr = TextEditingController();
  final projectController = TextEditingController();
  final siteController = TextEditingController();
  final supplierController = TextEditingController();
  final poNoController = TextEditingController();
  final poDateController = TextEditingController();

  RxInt poId =0.obs;
  RxInt selectedProjectId = 0.obs;
  RxInt selectedSiteId = 0.obs;

  RxList poQtyAmdMasList = [].obs;
  RxList poQtyAmdDetList = [].obs;
  RxList poQtyAmdInwList = [].obs;

  RxList<MaterialPurOrdAmdDetLink> getTransferDetList = <MaterialPurOrdAmdDetLink>[].obs;

  RxString saveButton = RequestConstant.SUBMIT.obs;

  Future getPoQtyAmdMas(trId,String MenuName, BuildContext context,String against) async {
    poQtyAmdMasList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdApproval(trId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdMasList.value = value.result!;
            saveButton.value = RequestConstant.APPROVAL;
            await getPoQtyAmdDet(trId);
            FocusScope.of(context).unfocus();
            await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => POQtyAmdEntryScreen(heading: MenuName,againstType: against,)));
          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      }
    });
  }

  Future getPoQtyAmdDet(trId) async {
    poQtyAmdDetList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdDetApproval(trId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdDetList.value = value.result!;

          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      }
    });
  }

  Future getPoQtyAmdInwList(poMasId,poDetId,mId) async {
    poQtyAmdInwList.value = [];
    await ClickUtils.run(() async {
      final value =
      await PendingListProvider.getPoQtyAmdInwList(poMasId,poDetId,mId);
      if (value != null) {
        if (value.success == true) {
          if (value.result!.isNotEmpty) {
            poQtyAmdInwList.value = value.result!;

          } else {
            BaseUtitiles.showToast("No Data Found");
          }
        } else {
          BaseUtitiles.showToast(value.message ?? 'Something went wrong..');
        }
      } else {
        BaseUtitiles.showToast(RequestConstant.SOMETHINGWENT_WRONG);
      }
    });
  }

  Future Save_EntryScreen(BuildContext context,int poId) async {
    await Future.delayed(const Duration(seconds:0));
    String body = poQtyAmdSaveModelToJson(PoQtyAmdSaveModel(
      id: poId,
      amdNo: amdNoController.text,
      amdDate: amdDateControlelr.text,
      amdType: amdTypeController.text,
      inwardType: poQtyAmdMasList.value[0].inwardType,
      projectId: selectedProjectId.value,
      siteId: selectedSiteId.value,
      purOrdMasId: poQtyAmdMasList.value[0].purOrdMasId,
      workOrdMasId: poQtyAmdMasList.value[0].workOrdMasId,
      inwardId: poQtyAmdMasList.value[0].inwardId,
      amdStatus: poQtyAmdMasList.value[0].appStatus,
      totalAmount: 0,
      remarks: "",
      materialPurOrdAmdDetLink: getDetDetails(poId),
    ));
    final list = await PendingListProvider.poQtyAmd_SaveApi(poId,body);
    if (list != null) {
      if(list["success"] == true){
        BaseUtitiles.showToast(list["message"]);
        BaseUtitiles.popMultiple(context, count: 3);
        await pendingListController.getPendingList();
      }
      else {
        BaseUtitiles.showToast(list["message"] ?? 'Something went wrong..');
        BaseUtitiles.popMultiple(context, count: 2);
      }
    }
    else {
      BaseUtitiles.showToast("Something went wrong..");
      BaseUtitiles.popMultiple(context, count: 3);
    }
  }

  List<MaterialPurOrdAmdDetLink>? getDetDetails(poId) {
    getTransferDetList.clear();
    print("XXXXXXXX...${poQtyAmdDetList.length}");
    for (int index = 0; index < poQtyAmdDetList.length; index++) {
      var list = MaterialPurOrdAmdDetLink(
          id: poId,
          materialPurOrdAmdMasId: poId,
          purOrdDetId: poQtyAmdDetList[index].purOrdDetId,
          workOrdDetId: poQtyAmdDetList[index].workOrdDetId,
          materialId: poQtyAmdDetList[index].materialid,
          scaleId: poQtyAmdDetList[index].scale,
          addQty: poQtyAmdDetList[index].adDqty,
          lessQty: poQtyAmdDetList[index].lesSqty,
          rate: poQtyAmdDetList[index].rate,
          sgstPercentage: poQtyAmdDetList[index].sgstPercentage,
          cgstPercentage: poQtyAmdDetList[index].cgstPercentage,
          igstPercentage: poQtyAmdDetList[index].igstPercentage,
          discntPercentage: poQtyAmdDetList[index].discntPercentage,
          gstRevised: poQtyAmdDetList[index].gstRevised,
      );
      getTransferDetList.add(list);
    }
    return getTransferDetList.value;
  }

}