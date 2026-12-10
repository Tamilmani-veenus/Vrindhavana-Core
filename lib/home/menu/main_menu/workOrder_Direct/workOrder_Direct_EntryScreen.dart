import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:vrindhavanacore/home/menu/main_menu/workOrder_Direct/workOrder_Direct_Itemlist.dart';
import '../../../../app_theme/app_colors.dart';
import '../../../../commonpopup/workorderActiveType.dart';
import '../../../../constants/ui_constant/icons_const.dart';
import '../../../../controller/auto_yrwise_no_controller.dart';
import '../../../../controller/bottomsheet_Controllers.dart';
import '../../../../controller/logincontroller.dart';
import '../../../../controller/projectcontroller.dart';
import '../../../../controller/reports_controller.dart';
import '../../../../controller/sitecontroller.dart';
import '../../../../controller/subcontcontroller.dart';
import '../../../../controller/workOrderBoq_Controller.dart';
import '../../../../controller/workorderDirect_Controller.dart';
import '../../../../utilities/apiconstant.dart';
import '../../../../utilities/baseutitiles.dart';
import '../../../../utilities/common_date_fields.dart';
import '../../../../utilities/requestconstant.dart';

class WorkOrdDirectEntryScreen extends StatefulWidget {
  final String heading;
  const WorkOrdDirectEntryScreen({super.key,required this.heading});

  @override
  State<WorkOrdDirectEntryScreen> createState() => _WorkOrdDirectEntryScreenState();
}

class _WorkOrdDirectEntryScreenState extends State<WorkOrdDirectEntryScreen> {

  WorkOrderDirectController workOrderDirectController=Get.put(WorkOrderDirectController());
  AutoYearWiseNoController autoYearWiseNoController = Get.put(AutoYearWiseNoController());
  ProjectController projectController = Get.put(ProjectController());
  SubcontractorController subcontractorController = Get.put(SubcontractorController());
  SiteController siteController = Get.put(SiteController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  LoginController loginController = Get.put(LoginController());
  WorkOrderBoqController workOrderBoqController = Get.put(WorkOrderBoqController());
  ReportsController reportsController = Get.put(ReportsController());


  @override
  void initState() {
    var duration = Duration(seconds: 0);
    Future.delayed(duration, () async {

      if (workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL) {
        workOrderDirectController.workOrder_editListApiDatas.forEach((element) {
          workOrderDirectController.workid = element.id!;
          workOrderDirectController.autoYearWiseNoController.text = element.workOrderNo.toString();
          workOrderDirectController.workOrdentryDateController.text = element.entryDate.toString();
          projectController.projectname.text = element.projectName.toString();
          projectController.selectedProjectId.value = element.projectId;
          siteController.Sitename.text = element.siteName.toString();
          siteController.selectedsiteId.value = element.siteId;
          subcontractorController.Subcontractorname.text = element.subContractorName.toString();
          subcontractorController.selectedSubcontId.value = element.subContractorId;
          reportsController.companyName.text = element.companyName;
          reportsController.selectedCompanyId.value = element.companyId;
          workOrderDirectController.WorkStatusTypeText.text = element.workStatus == "C" ? "Completed" : "Pending";
          workOrderDirectController.WorkOrdActiveTypeText.text = element.active == "Y" ? "Active" : "Inactive";
          workOrderDirectController.PreparedByController.text = element.createdName.toString();
          workOrderDirectController.createdById.value = element.createdBy;
          workOrderDirectController.RemarksController.text = element.remarks.toString();
        });
      }

      await workOrderDirectController.WorkOrder_CalculationList();

      if (workOrderDirectController.saveButton.value == RequestConstant.SUBMIT) {
        await autoYearWiseNoController.AutoYearWiseNo("WORK ORDER DIRECT");
        workOrderDirectController.autoYearWiseNoController.text = autoYearWiseNoController.WorkOrdDirect_autoYrWise.value;
        workOrderDirectController.workOrdentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
        workOrderDirectController.workid = 0;
        subcontractorController.selectedWorkOrderId.value = 0;
        projectController.projectname.text = "--SELECT--";
        projectController.selectedProjectId.value = 0;
        siteController.Sitename.text = "--SELECT--";
        siteController.selectedsiteId.value = 0;
        subcontractorController.Subcontractorname.text = "--SELECT--";
        subcontractorController.selectedSubcontId.value=0;
        workOrderDirectController.WorkOrdActiveTypeText.text = "--SELECT--";
        workOrderDirectController.workOrdActTypeID.value = "0";
        workOrderDirectController.WorkStatusTypeText.text = "--SELECT--";
        workOrderDirectController.workOrdStsTypeId.value = "0";
        reportsController.companyName.text = "--SELECT--";
        reportsController.selectedCompanyId.value = 0;
        workOrderDirectController.PreparedByController.text = loginController.EmpName();
        workOrderDirectController.RemarksController.text = "";
        workOrderDirectController.createdById.value=0;
        workOrderDirectController.workOrder_itemlistTable_Delete();
        workOrderDirectController.ItemGetTableListdata.value.clear();
        workOrderDirectController.rebateAmount.text = "0.0";
        workOrderDirectController.workOrdamount.text = "0.0";
        workOrderDirectController.Roundoff.text = "0.0";
        workOrderDirectController.netpayamt.text = "0.0";
        workOrderBoqController.termsAndCondition.clear();
        workOrderBoqController.filteredTermsAndCondition.clear();
        workOrderBoqController.selectedTerms.clear();
      }
      if (!mounted) return;

      setState(() {});
    });
    super.initState();
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: Form(
        key: _formKey,
        child: SafeArea(
          top: false,
          child: Scaffold(
            backgroundColor: Setmybackground,
            body: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  SizedBox(height: 40),
                  Container(
                    margin: EdgeInsets.only(left: 15, right: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.heading,
                            style: TextStyle(
                                fontSize: workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.SUBMIT? RequestConstant.Heading_Font_SIZE : 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Back",
                              style: TextStyle(color: Colors.grey, fontSize: 18),
                            ))
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          readOnly: true,
                          controller: workOrderDirectController.autoYearWiseNoController,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              labelText: "Work Order No",
                              labelStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: RequestConstant.Lable_Font_SIZE),
                              prefixIconConstraints:
                              BoxConstraints(minWidth: 0, minHeight: 0),
                              prefixIcon: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 8),
                                  child: ConstIcons.requestNo)),
                        ),
                      ),
                    ),
                  ),

                  CommonDateFields(
                    date1: CommonDateFieldConfig(
                      title: "Work Order Date",
                      value: workOrderDirectController.workOrdentryDateController.text,
                      controller: workOrderDirectController.workOrdentryDateController,
                      selectable: loginController.user.value.userType != "S",
                      initialDate: DateTime.tryParse(
                        workOrderDirectController.workOrdentryDateController.text,
                      ) ??
                          DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                      onChanged: (date) {
                        setState(() {
                          workOrderDirectController.workOrdentryDateController
                              .text =  CommonDateUtils.formatApiDate(date);
                        });

                      },
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: projectController.projectname,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Project Name",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.projectName),
                          ),
                          onTap: () async {
                            if(workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              await projectController.getProjectList();
                              if(mounted) {
                                bottomsheetControllers.ProjectName(context,
                                    projectController.getdropDownvalue.value);
                              }}
                          },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 10, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: siteController.Sitename,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: RequestConstant.SITE_NAME,
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.siteName),
                          ),
                          onTap: () {
                            if(workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              setState(() {
                                bottomsheetControllers.SiteName(context,
                                    siteController.getSiteDropdownvalue.value);
                              });}
                          },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: subcontractorController.Subcontractorname,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: RequestConstant.SUBCONTRACTOR_NAME,
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.subcontractorName),
                          ),
                          onTap: () async {
                            if(workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              await subcontractorController.getSubcontList(context,
                                  projectController.selectedProjectId.value,
                                  siteController.selectedsiteId.value,"");
                              bottomsheetControllers.SubcontractorName(context,
                                  subcontractorController.getdropDownvalue.value);
                            } },
                          validator: (value) {
                            if (value!.isEmpty || value == "--Select--" || value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: workOrderDirectController.WorkOrdActiveTypeText,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Active Status",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: Icon(Icons.task_alt,color: Theme.of(context).primaryColor,)),
                          ),
                          validator: (value) {
                            if (value!.isEmpty ||
                                value == "--Select--" ||
                                value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                          onTap: () async {
                            if(workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return WorkOrderType_Alert();
                                  });}

                          },
                        ),
                      ),
                    ),
                  ),
                  if(AppClient.isVrindhavana) Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: reportsController.companyName,
                          cursorColor: Colors.black,
                          style: const TextStyle(color: Colors.black),
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Company Name",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.billType

                            ),
                          ),
                          validator: (value) {
                            if (value!.isEmpty ||
                                value == "--Select--" ||
                                value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                          onTap: () async {
                            await reportsController.getCompanyReportList(type: "WorkOrder");
                            bottomsheetControllers.CompanyName(context, reportsController.getCompanyDropDownvalue.value,type: "cashbook");
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: workOrderDirectController.WorkStatusTypeText,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Work Status",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: Icon(Icons.pending_actions,color: Theme.of(context).primaryColor,)),
                          ),
                          validator: (value) {
                            if (value!.isEmpty ||
                                value == "--Select--" ||
                                value == "--SELECT--") {
                              return '\u26A0 ${RequestConstant.VALIDATE}';
                            }
                            return null;
                          },
                          onTap: () async {
                            if(workOrderDirectController.saveButton.value == RequestConstant.RESUBMIT || workOrderDirectController.saveButton.value == RequestConstant.VERIFY || workOrderDirectController.saveButton.value == RequestConstant.APPROVAL)
                            {}
                            else{
                              showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return WorkOrderStsType_Alert();
                                  });}

                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          readOnly: true,
                          controller: workOrderDirectController.PreparedByController,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Prepared by",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: Icon(Icons.content_paste_go,color: Theme.of(context).primaryColor,)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 10, right: 10),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.white70, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.always,
                          controller: workOrderDirectController.RemarksController,
                          cursorColor: Colors.black,
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            labelText: "Remarks",
                            labelStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: RequestConstant.Lable_Font_SIZE),
                            prefixIconConstraints:
                            BoxConstraints(minWidth: 0, minHeight: 0),
                            prefixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 8),
                                child: ConstIcons.remarks),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: BaseUtitiles.getheightofPercentage(context, 1)),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              height: BaseUtitiles.getheightofPercentage(context, 4),
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  InkWell(
                    child: Container(
                      margin: EdgeInsets.only(left: 20, right: 20),
                      width: BaseUtitiles.getWidthtofPercentage(context, 25),
                      height: BaseUtitiles.getheightofPercentage(context, 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Theme.of(context).primaryColor

                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "NEXT",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color: Colors.white
                        ),
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        if(_formKey.currentState!.validate()){
                          _formKey.currentState!.save();
                          // workOrderDirectController.tobededadv.addListener(() {
                          //   workOrderDirectController.updateAdvanceReadOnly();
                          // });
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WorkOrderDirectItemList(heading: "Work Order Direct Item Lists",)));
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
