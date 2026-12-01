import 'package:vrindhavanacore/controller/logincontroller.dart';
import 'package:vrindhavanacore/controller/reports_controller.dart';
import 'package:vrindhavanacore/controller/transfer_acknowledgment_pending_controller.dart';
import '../controller/projectcontroller.dart';
import '../home/mrn_report/mrn_popup.dart';
import '../home/pdf_generate/pdf_model/pdfmodel.dart';
import '../provider/common_provider.dart';
import '../provider/reports_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vrindhavanacore/models/mrnreq_tracker_reportmodel.dart';
import '../models/sitedropdownresponse_model.dart';
import '../utilities/baseutitiles.dart';
import 'fromproject_ccontroller.dart';
import 'fromsite_controller.dart';

class SiteController extends GetxController {
  final Sitename = TextEditingController();
  final headNameController = TextEditingController();
  RxList getSiteDropdownvalue = [].obs;
  RxList getToSiteDropdownvalue = [].obs;
  RxList getHeadNameDropdownvalue = [].obs;
  RxList mainlist = [].obs;
  RxList siteDropdownId = [].obs;
  RxList siteDropdownName = [].obs;
  RxInt selectedsiteId = 0.obs;
  RxInt selectedHeadId = 0.obs;
  RxString selectedsitedropdownName = "".obs;
  ProjectController projectController = Get.put(ProjectController());
  ReportsController reportsController = Get.put(ReportsController());
  LoginController loginController = Get.put(LoginController());
  FromSiteController fromsiteController = Get.put(FromSiteController());
  FromProjectController fromprojectController =
      Get.put(FromProjectController());
  TransferAcknowledgmentPendingController transferAcknowController =
      Get.put(TransferAcknowledgmentPendingController());

  final FromdateController = TextEditingController();
  final TodateController = TextEditingController();
  RxList mrnListValue = [].obs;
  RxList<ReqTrackResult> mrnReqTrackerListValue = <ReqTrackResult>[].obs;
  RxList<ProjectModel> mrnReqTrackerAbstractListValue =
      <ProjectModel>[].obs;
  List<PdfListModel> getMNRList_Pdf = <PdfListModel>[];
  RxList selctListDatas = [].obs;
  int checkColor = 0;

  Future subcontEntry_siteDropdowntList(BuildContext context, int editvalue,
      {String? type}) async {
    getSiteDropdownvalue.value.clear();
    final value = await CommonProvider.getSiteDropdown(
        type == "transb/wproj&site"
            ? fromprojectController.selectedProjectId.value
            : type == "transAck"
                ? transferAcknowController.frProjectID.value
                : type == "StoreTransfer"
                    ? projectController.selectedProjectId.value
                    : type == "Report"
                        ? reportsController.selectedProjectId.value
                        : projectController.selectedProjectId.value,
        0,
        type == "StoreTransfer" ? "StoreTransfer" : "Fromsite",
        toSiteId: selectedsiteId.value);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          getSiteDropdownvalue.value = value.result!;
          if(type == "Report")
            {
              getSiteDropdownvalue.value.insert(
                0,
                Result(siteId: 0, siteName: "--ALL--"),
              );
            }

        } else {
          BaseUtitiles.showToast(value.message ?? "No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future toSiteDropdowntList() async {
    getToSiteDropdownvalue.value.clear();
    final value = await CommonProvider.getSiteDropdown(
        projectController.selectedProjectId.value,
        fromsiteController.selectedsiteId.value,
        "Tosite");
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          getToSiteDropdownvalue.value = value.result!;
        } else {
          BaseUtitiles.showToast(value.message ?? "No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future headNameList(type) async {
    getHeadNameDropdownvalue.value = [];
    final value = await CommonProvider.dprNewHeadNameDropdown(selectedsiteId.value, type,projectController.selectedProjectId);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          getHeadNameDropdownvalue.value = value.result!;
        } else {
          BaseUtitiles.showToast(value.message ?? "No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future getMrnReporttList() async {
    mrnListValue.value.clear();
    final value = await ReportsProvider.getMrn_Report_List(
        reportsController.selectedProjectId.value,
        reportsController.selectedsiteId.value,
        FromdateController.text,
        TodateController.text,reportsController.materialDropdowntId.value);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          mrnListValue.value = value.result!;
        } else {
          BaseUtitiles.showToast(value.message ?? "No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  // Future getMrnReqTrackerList() async {
  //   mrnReqTrackerListValue.value=[];
  //   final value = await ReportsProvider.getMrnReqTrackerRptList(
  //       reportsController.selectedProjectId.value,
  //       reportsController.selectedsiteId.value,
  //       reportsController.materialDropdowntId.value,
  //       FromdateController.text,
  //       TodateController.text,reportsController.mrn_Track_type_DPR.value);
  //   if (value != null) {
  //     if (value.success == true) {
  //       if (value.result!.isNotEmpty) {
  //         mrnReqTrackerListValue.value = value.result!;
  //       }
  //       if (value.abstractResult != null &&
  //           value.abstractResult!.isNotEmpty) {
  //         mrnReqTrackerAbstractListValue.value = value.abstractResult!;
  //       } else {
  //         BaseUtitiles.showToast(value.message ?? "No Data Found");
  //       }
  //     } else {
  //       BaseUtitiles.showToast(value.message ?? "Something went wrong..");
  //     }
  //   } else {
  //     BaseUtitiles.showToast("Something went wrong..");
  //   }
  // }

  Future getMrnReqTrackerList() async {
    mrnReqTrackerListValue.clear();
    mrnReqTrackerAbstractListValue.clear();

    final value = await ReportsProvider.getMrnReqTrackerRptList(
      reportsController.selectedProjectId.value,
      reportsController.selectedsiteId.value,
      reportsController.materialDropdowntId.value,
      FromdateController.text,
      TodateController.text,
      reportsController.mrn_Track_type_DPR.value,
    );

    if (value != null) {
      if (value.success == true) {

        if (reportsController.mrn_Track_type_DPR.value == "D") {

          if (value.result != null && value.result!.isNotEmpty) {
            mrnReqTrackerListValue.value = value.result!;
          } else {
            BaseUtitiles.showToast(value.message ?? "No Data Found");
          }

        } else {

          if (value.abstractResult != null && value.abstractResult!.isNotEmpty) {
            mrnReqTrackerAbstractListValue.value = value.abstractResult!;
          } else {
            BaseUtitiles.showToast(value.message ?? "No Data Found");
          }
        }

      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }

  Future OnItemsSelected(
      int slectid, String MrnReqNo, BuildContext context) async {
    final value = await ReportsProvider.onItemSelctMrnList(slectid);
    if (value != null) {
      if (value.success == true) {
        if (value.result!.isNotEmpty) {
          selctListDatas.value = value.result!;
          return showDialog(
              context: context,
              builder: (BuildContext context) {
                return mrnPopup(list: selctListDatas.value, MrnReqNo: MrnReqNo);
              });
        } else {
          BaseUtitiles.showToast(value.message ?? "No Data Found");
        }
      } else {
        BaseUtitiles.showToast(value.message ?? "Something went wrong..");
      }
    } else {
      BaseUtitiles.showToast("Something went wrong..");
    }
  }
}
