import 'dart:io';
import 'package:flutter/services.dart';
import 'package:vrindhavanacore/home/menu/daily_entries/subcont_nmr_weekbill_site/subcont_nmr_deduction_site.dart';
import '../../../../app_theme/app_colors.dart';
import '../../../../constants/ui_constant/icons_const.dart';
import '../../../../controller/auto_yrwise_no_controller.dart';
import '../../../../controller/bottomsheet_Controllers.dart';
import '../../../../controller/dailyentries_controller.dart';
import '../../../../controller/logincontroller.dart';
import '../../../../controller/nmrweeklybill_controller.dart';
import '../../../../controller/projectcontroller.dart';
import '../../../../controller/reports_controller.dart';
import '../../../../controller/sitecontroller.dart';
import '../../../../controller/subcontcontroller.dart';
import '../../../../utilities/apiconstant.dart';
import '../../../../utilities/baseutitiles.dart';
import '../../../../utilities/common_date_fields.dart';
import '../../../../utilities/requestconstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class Subcont_Nmr_EntryScreen_Site extends StatefulWidget {
  final String heading;
  const Subcont_Nmr_EntryScreen_Site({Key? key,required this.heading}) : super(key: key);

  @override
  State<Subcont_Nmr_EntryScreen_Site> createState() => _Subcont_Nmr_EntryScreenState_Site();
}

class _Subcont_Nmr_EntryScreenState_Site extends State<Subcont_Nmr_EntryScreen_Site> {

  ProjectController projectController = Get.put(ProjectController());
  SubcontractorController subcontractorController = Get.put(SubcontractorController());
  SiteController siteController = Get.put(SiteController());
  AutoYearWiseNoController autoYearWiseNoController=Get.put(AutoYearWiseNoController());
  NMRWklyController nmrWklyController= Get.put(NMRWklyController());
  DailyEntriesController dailyEntriesController = Get.put(DailyEntriesController());
  BottomsheetControllers bottomsheetControllers = Get.put(BottomsheetControllers());
  LoginController loginController = Get.put(LoginController());
  ReportsController reportsController = Get.put(ReportsController());


  @override
  void initState(){
    var duration = Duration(seconds: 0);
    Future.delayed(duration,() async {
      if(nmrWklyController.saveButton.value == RequestConstant.SUBMIT){
        nmrWklyController.NmritemList.value=[];
        projectController.projectname.text="--SELECT--";
        projectController.selectedProjectId.value=0;
        siteController.Sitename.text="--SELECT--";
        siteController.selectedsiteId.value=0;
        subcontractorController.Subcontractorname.text="--SELECT--";
        subcontractorController.selectedSubcontId.value=0;
        reportsController.companyName.text = "--SELECT--";
        reportsController.selectedCompanyId.value = 0;
        subcontractorController.InvoiceNo.text = "";
        nmrWklyController.createdById.value = 0;
        nmrWklyController.RemarksController.text = "";
        nmrWklyController.NmrentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
        nmrWklyController.FromdateController.text=BaseUtitiles.initiateCurrentDateFormat();
        nmrWklyController.TodateController.text=BaseUtitiles.initiateCurrentDateFormat();
        await autoYearWiseNoController.AutoYearWiseNo("NMR WEEKLY BILL");
        nmrWklyController.autoYearWiseNoController.text=autoYearWiseNoController.NMR_autoYrsWise.value;
      }

      await nmrWklyController.DirectBill_CalculationList();

      if(nmrWklyController.saveButton.value == RequestConstant.RESUBMIT || nmrWklyController.saveButton.value == RequestConstant.VERIFY || nmrWklyController.saveButton.value == RequestConstant.APPROVAL){
        nmrWklyController.EditListSaveDatas.value.forEach((element) {
          siteController.Sitename.text=element.siteName.toString();
          projectController.projectname.text=element.projectName.toString();
          subcontractorController.Subcontractorname.text=element.subContractorName.toString();
          siteController.selectedsiteId.value=element.siteId;
          projectController.selectedProjectId.value=element.projectId;
          subcontractorController.selectedSubcontId.value=element.subContractorId;
          subcontractorController.InvoiceNo.text = element.billNo;
          nmrWklyController.NmritemList.value= element.subContractorNmrBillDetS;
          nmrWklyController.autoYearWiseNoController.text=element.workNo!;
          nmrWklyController.NmrentryDateController.text =element.entryDate!;
          nmrWklyController.FromdateController.text=element.fromDate!;
          nmrWklyController.TodateController.text=element.toDate!;
          nmrWklyController.RemarksController.text=element.remarks!;
          nmrWklyController.createdById.value = element.createdBy;
          reportsController.companyName.text = element.companyName;
          reportsController.selectedCompanyId.value = element.companyId;

        });
      }
      if (!mounted) return;

      setState(() {});
    });
    super.initState();
  }

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 100/100;
    final double height = MediaQuery.of(context).size.height * 50/100;
    return GestureDetector(
      onTap: (){
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: SafeArea( top: false,
        child: Scaffold(
          backgroundColor: Setmybackground,
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Form(
                  key: _formkey,
                  child: Column(
                    children: <Widget>[
                      SizedBox(height: 40),
                      Container(
                        margin: const EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.heading,
                                style: TextStyle(
                                    fontSize: nmrWklyController.saveButton.value == RequestConstant.VERIFY || nmrWklyController.saveButton.value == RequestConstant.APPROVAL ? 16 : RequestConstant.Heading_Font_SIZE,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("Back", style: TextStyle(color: Colors.grey, fontSize: 18)))
                          ],
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Container(
                              margin: const EdgeInsets.only(top: 5, left: 10),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(color: Colors.white70, width: 1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 3,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 3, left: 10, bottom: 5),
                                  child: TextFormField(
                                    readOnly: true,
                                    controller: nmrWklyController.autoYearWiseNoController,
                                    cursorColor: Colors.black,
                                    style: const TextStyle(color: Colors.black),
                                    decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.zero,
                                      border: InputBorder.none,
                                      labelText: "Request No",
                                      labelStyle: TextStyle(
                                          color: Colors.grey,
                                          fontSize:
                                          RequestConstant.Lable_Font_SIZE),
                                      prefixIconConstraints:
                                      BoxConstraints(minWidth: 0, minHeight: 0),
                                      prefixIcon: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 8, horizontal: 8),
                                          child: ConstIcons.requestNo),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: CommonDateFields(
                              date1: CommonDateFieldConfig(
                                title: "Date",
                                value: nmrWklyController.NmrentryDateController.text,
                                controller: nmrWklyController.NmrentryDateController,
                                selectable: loginController.user.value.userType != "S",
                                initialDate: DateTime.tryParse(
                                  nmrWklyController.NmrentryDateController.text,
                                ) ??
                                    DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime.now(),
                                onChanged: (date) {
                                  setState(() {
                                    nmrWklyController.NmrentryDateController.text =
                                        CommonDateUtils.formatApiDate(date);
                                  });
                                },
                              ),
                            ),
                          ),

                        ],
                      ),
                      Container (
                        margin: const EdgeInsets.only(top: 2, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: projectController.projectname,
                              cursorColor: Colors.black,
                              autovalidateMode: AutovalidateMode.always,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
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
                                if(nmrWklyController.saveButton.value == RequestConstant.RESUBMIT || nmrWklyController.NmritemList.value.length>0){
                                }
                                else{
                                  await projectController.getProjectList();
                                  bottomsheetControllers.ProjectName(context, projectController.getdropDownvalue.value);
                                }
                              },
                              validator: (value) {
                                if (value!.isEmpty || value == "--SELECT--" || value == "--Select--") {
                                  return '\u26A0 ${RequestConstant.VALIDATE}';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 2, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: siteController.Sitename,
                              cursorColor: Colors.black,
                              autovalidateMode: AutovalidateMode.always,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Site Name",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                                    child: ConstIcons.siteName),
                              ),
                              onTap: () async {
                                if(nmrWklyController.saveButton.value == RequestConstant.RESUBMIT || nmrWklyController.NmritemList.value.length>0){

                                }
                                else{
                                  bottomsheetControllers.SiteName(context, siteController.getSiteDropdownvalue.value);
                                }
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
                        margin: const EdgeInsets.only(top: 2, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              readOnly: true,
                              controller: subcontractorController.Subcontractorname,
                              autovalidateMode: AutovalidateMode.always,
                              cursorColor: Colors.black,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "SubContractor Name",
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
                                if(nmrWklyController.saveButton.value == RequestConstant.RESUBMIT || nmrWklyController.NmritemList.value.length>0||projectController.selectedProjectId.value==0||siteController.selectedsiteId.value==0){
                                }
                                else{
                                  bottomsheetControllers.SubcontractorName(context, subcontractorController.getdropDownvalue.value);
                                }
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
                        margin: const EdgeInsets.only(top: 2, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              controller: subcontractorController.InvoiceNo,
                              autovalidateMode: AutovalidateMode.always,
                              cursorColor: Colors.black,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                labelText: "Bill No",
                                labelStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: RequestConstant.Lable_Font_SIZE),
                                prefixIconConstraints:
                                BoxConstraints(minWidth: 0, minHeight: 0),
                                prefixIcon: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 8),
                                    child: ConstIcons.dcNo),
                              ),
                              onTap: () {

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
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(top: 10,bottom: 10,right: 10,left: 10),
                        height: BaseUtitiles.getheightofPercentage(context, 4),
                        width: BaseUtitiles.getWidthtofPercentage(context, 60),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Theme.of(context).primaryColor,
                          boxShadow: const [
                            BoxShadow(
                                offset: Offset(0, 10),
                                blurRadius: 35,
                                color: Colors.grey
                            ),
                          ],
                        ),
                        child: const Text("Sub Contractor Work Done Details",style: TextStyle(color: Colors.white),),
                      ),
                      CommonDateFields(
                        date1: CommonDateFieldConfig(
                          title: "From Date",
                          value: nmrWklyController.FromdateController.text,
                          controller: nmrWklyController.FromdateController,
                          selectable: true,
                          initialDate: DateTime.tryParse(
                            nmrWklyController.FromdateController.text,
                          ) ??
                              DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                          onChanged: (date) {
                            setState(() {
                              nmrWklyController.FromdateController.text =
                                  CommonDateUtils.formatApiDate(date);
                            });
                          },
                        ),
                        date2: CommonDateFieldConfig(
                          title: "To Date",
                          value: nmrWklyController.TodateController.text,
                          controller: nmrWklyController.TodateController,
                          selectable: true,
                          initialDate: DateTime.tryParse(
                              nmrWklyController.TodateController.text) ??
                              DateTime.now(),
                          firstDate: DateTime.tryParse(
                              nmrWklyController.FromdateController.text) ??
                              DateTime.now(),
                          lastDate: DateTime(2100),
                          onChanged: (date) {
                            setState(() {
                              nmrWklyController.TodateController.text =
                                  CommonDateUtils.formatApiDate(date);
                            });
                          },
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 2, left: 10, right: 10),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: Colors.white70, width: 1),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 3, left: 10, bottom: 5),
                            child: TextFormField(
                              controller: nmrWklyController.RemarksController,
                              cursorColor: Colors.black,
                              style: const TextStyle(color: Colors.black),
                              decoration: const InputDecoration(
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
                      Container(
                        height: BaseUtitiles.getheightofPercentage(context, 4),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            primary: Theme.of(context).primaryColor,
                            //background color of button
                            side: BorderSide(width: 3, color: Colors.white),
                            //border width and color
                            elevation: 3,
                            //elevation of button
                            shape: RoundedRectangleBorder(
                              //to set border radius to button
                                borderRadius: BorderRadius.circular(30)),),
                          child: Text(RequestConstant.SUBMIT,style: TextStyle(color: Colors.white)),
                          onPressed: () async {
                            if(_formkey.currentState!.validate())
                            {
                              _formkey.currentState!.save();
                              if(nmrWklyController.saveButton.value == RequestConstant.RESUBMIT){
                              }
                              else{
                                if(projectController.selectedProjectId.value!=0
                                    && siteController.selectedsiteId.value !=0
                                    &&  subcontractorController.selectedSubcontId.value!=0){
                                  // await nmrWklyController.getNmrcheckstatusCount(
                                  //     projectController.selectedProjectId.value,
                                  //     subcontractorController.selectedSubcontId.value.toString(),
                                  //     siteController.selectedsiteId.value,
                                  //     nmrWklyController.FromdateController.text,
                                  //     nmrWklyController.TodateController.text);
                                  // await nmrWklyController.getNmrcheckstatus(
                                  //     projectController.selectedProjectId.value,
                                  //     subcontractorController.selectedSubcontId.value.toString(),
                                  //     siteController.selectedsiteId.value,
                                  //     nmrWklyController.FromdateController.text,
                                  //     nmrWklyController.TodateController.text,context);
                                  await nmrWklyController.submit_getNmrItemList_Site();

                                }
                              }
                            }


                          },
                        ),
                      ),


                      SizedBox(height: height),

                    ],
                  ),
                ),
              ),
              Obx(()=>Visibility(
                visible: nmrWklyController.NmritemList.value.isEmpty?false:true,
                child: SizedBox(
                  height: BaseUtitiles.getheightofPercentage(context, 100),
                  child: DraggableScrollableSheet(
                    minChildSize: 0.1,
                    maxChildSize: 0.9,
                    initialChildSize: 0.3,
                    builder: (BuildContext context,
                        ScrollController scrollController) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Setmybackground,
                          borderRadius: new BorderRadius.only(
                            topLeft: const Radius.circular(40.0),
                            topRight: const Radius.circular(40.0),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  child: Column(
                                    children: [
                                      SizedBox(height: 10),
                                      ListDetailss(context,scrollController),
                                      // ListDetails(),
                                    ],
                                  ),
                                )),
                            IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: new BorderRadius.only(
                                    topLeft: const Radius.circular(40.0),
                                    topRight: const Radius.circular(40.0),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(top: 20, bottom: 20),
                                      height: 5,
                                      width: 60,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),)),

            ],
          ),
          bottomNavigationBar: Container(
            height: BaseUtitiles.getheightofPercentage(context, 4),
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                // Visibility(
                //   visible: dailyEntriesController.screenCheck == "PendingScreen" ? false : true,
                //   child:
                if(nmrWklyController.saveButton.value == RequestConstant.SUBMIT)     Expanded(
                  child: InkWell(
                    child: Container(
                      margin: EdgeInsets.only(left: 20, right: 20),
                      height: BaseUtitiles.getheightofPercentage(context, 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Colors.white

                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Reset",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color:
                            Theme.of(context).primaryColor
                        ),
                      ),
                    ),
                    onTap: () {
                      ResetAlert(context);
                    },
                  ),
                ),
                // ),
                Expanded(
                  child: InkWell(
                      child: Container(
                        margin: EdgeInsets.only(left: 20, right: 20),
                        height: BaseUtitiles.getheightofPercentage(context, 4),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Theme.of(context).primaryColor

                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Next",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: RequestConstant.Lable_Font_SIZE,
                              color: Colors.white
                          ),
                        ),
                      ),
                      onTap: () {
                        if(_formkey.currentState!.validate()) {
                          _formkey.currentState!.save();
                          if(nmrWklyController.NmritemList.isEmpty)
                          {}
                          else {
                            nmrWklyController.tobededadv.addListener(() {
                              nmrWklyController.updateAdvanceReadOnly();
                            });
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) => const Subcont_NMR_Deduction_Site()));
                          }}
                      }
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future ResetAlert(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Alert!'),
        content: Text('Are you sure to Reset?'),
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
                    color: Colors.grey.shade400,
                    //color of divider
                    width: 5,
                    //width space of divider
                    thickness: 2,
                    //thickness of divier line
                    indent: 15,
                    //Spacing at the top of divider.
                    endIndent: 15, //Spacing at the bottom of divider.
                  ),
                  Expanded(
                    child: TextButton(
                        onPressed: () async {
                          Future.delayed(Duration(seconds: 0),(){
                            nmrWklyController.NmritemList.value=[];
                            projectController.projectname.text="--SELECT--";
                            projectController.selectedProjectId.value=0;
                            siteController.Sitename.text="--SELECT--";
                            siteController.selectedsiteId.value=0;
                            subcontractorController.Subcontractorname.text="--SELECT--";
                            subcontractorController.selectedSubcontId.value=0;
                            subcontractorController.InvoiceNo.text = "";
                            nmrWklyController.RemarksController.text = "";
                            nmrWklyController.NmrentryDateController.text = BaseUtitiles.initiateCurrentDateFormat();
                            nmrWklyController.FromdateController.text=BaseUtitiles.initiateCurrentDateFormat();
                            nmrWklyController.TodateController.text=BaseUtitiles.initiateCurrentDateFormat();
                            nmrWklyController.autoYearWiseNoController.text=autoYearWiseNoController.NMR_autoYrsWise.value;
                          });
                          Navigator.pop(context);
                        },
                        child: Text("Reset",
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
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

  Widget ListDetailss(BuildContext context,ScrollController scrollController ) {
    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          SizedBox(height: BaseUtitiles.getheightofPercentage(context, 4)),
          Container(
            margin: EdgeInsets.only(
              top: 10,
              left: 4,
              right: 4,
            ),
            height: BaseUtitiles.getheightofPercentage(context, 80),
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: nmrWklyController.NmritemList.value.length,
              itemBuilder: (BuildContext context, int index) {
                nmrWklyController.textControllersInitiate();
                return SingleChildScrollView(
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    elevation: 5,
                    color: Colors.white,
                    // margin: EdgeInsets.only(left: 10, right: 10,bottom: 10),
                    child: Container(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.only(left: 5, bottom: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          nmrWklyController.NmritemList.value[index].siteName.toString(),
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontSize: RequestConstant.Lable_Font_SIZE,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          "( ${nmrWklyController.NmritemList.value[index].categoryName} )",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: RequestConstant.Lable_Font_SIZE,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (AppClient.isRKCPL)
                                  Text(
                                    "₹ ${nmrWklyController.NmritemList.value[index].rate}",
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: RequestConstant.Lable_Font_SIZE,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          AppClient.isRKCPL ? Column(
                            children: [
                              // ROW 1 - Total Nos, Total Nos Amt
                              Row(
                                children: [
                                  Expanded(child: horizontalInput(
                                    label: "Total Nos",
                                    controller: nmrWklyController.TotalNosController[index],
                                  )),
                                  Expanded(child: horizontalInput(
                                    label: "Total Nos Amt",
                                    controller: nmrWklyController.TotalNosAmtController[index],
                                  )),
                                ],
                              ),

                              // ROW 2 - MOR OT Hrs, MOR OT Amt
                              Row(
                                children: [
                                  Expanded(child: horizontalInput(
                                    label: "MOR OT Hrs",
                                    controller: nmrWklyController.MOROTHrsController[index],
                                  )),
                                  Expanded(child: horizontalInput(
                                    label: "MOR OT Amt",
                                    controller: nmrWklyController.MOROTAmtController[index],
                                  )),
                                ],
                              ),

                              // ROW 3 - EVE OT Hrs, EVE OT Amt
                              Row(
                                children: [
                                  Expanded(child: horizontalInput(
                                    label: "EVE OT Hrs",
                                    controller: nmrWklyController.EVEOTHrsController[index],
                                  )),
                                  Expanded(child: horizontalInput(
                                    label: "EVE OT Amt",
                                    controller: nmrWklyController.EVEOTAmtController[index],
                                  )),
                                ],
                              ),

                              // ROW 4 - Total OT Amt, Net Amt
                              Row(
                                children: [
                                  Expanded(child: horizontalInput(
                                    label: "Total OT Amt",
                                    controller: nmrWklyController.TotalOTController[index],
                                  )),
                                  Expanded(child: horizontalInput(
                                    label: "Net Amt",
                                    controller: nmrWklyController.NetAmtController[index],
                                  )),
                                ],
                              ),
                            ],
                          ): Column(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 5, left: 5, right: 3),
                                child: Row(
                                  children: <Widget>[
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Total Nos",
                                        style: TextStyle(color: Colors.black,fontSize: 12.0,),
                                      ),
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: Container(
                                          margin: EdgeInsets.only(right: 11),
                                          height: BaseUtitiles.getheightofPercentage(
                                              context, 4),
                                          child: TextField(
                                            style: TextStyle(color: Colors.black),
                                            controller: nmrWklyController
                                                .TotalNosController[index],
                                            readOnly: true,
                                            cursorColor: Colors.black,
                                            keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                            inputFormatters: [
                                              TextInputFormatter.withFunction((oldValue, newValue) {
                                                return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                                    ? newValue
                                                    : oldValue;
                                              }),
                                            ],
                                            textAlign: TextAlign.center,
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.fromLTRB(
                                                  8.0, 0.0, 8.0, 0.0),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                            ),
                                            // onChanged: (value) {
                                            //   nmrWklyController
                                            //       .clickEdit(value);
                                            // }
                                          ),
                                        )),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Total OT Amt",
                                        style: TextStyle(color: Colors.black,fontSize: 12.0,),
                                      ),
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: Container(
                                          margin: EdgeInsets.only(right: 11),
                                          height: BaseUtitiles.getheightofPercentage(context, 4),
                                          child: TextField(
                                            readOnly: true,
                                            controller: nmrWklyController.TotalOTController[index],
                                            style: TextStyle(color: Colors.black),
                                            cursorColor: Colors.black,
                                            keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                            inputFormatters: [
                                              TextInputFormatter.withFunction((oldValue, newValue) {
                                                return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                                    ? newValue
                                                    : oldValue;
                                              }),
                                            ],
                                            textAlign: TextAlign.center,
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.fromLTRB(
                                                  8.0, 0.0, 8.0, 0.0),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                            ),
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 10, left: 5, right: 3),
                                child: Row(crossAxisAlignment: CrossAxisAlignment.center,
                                  children: <Widget>[
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "",
                                        style: TextStyle(color: Colors.black,fontSize: 12.0,),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "NetAmt",
                                        style: TextStyle(color: Colors.black,fontSize: 12.0,),
                                      ),
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: Container(
                                          margin: EdgeInsets.only(left: 8),
                                          height: BaseUtitiles.getheightofPercentage(context, 4),
                                          child: TextField(
                                            readOnly: true,
                                            controller: nmrWklyController.NetAmtController[index],
                                            style: TextStyle(color: Colors.black),
                                            cursorColor: Colors.black,
                                            keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                            inputFormatters: [
                                              TextInputFormatter.withFunction((oldValue, newValue) {
                                                return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                                    ? newValue
                                                    : oldValue;
                                              }),
                                            ],
                                            textAlign: TextAlign.center,
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.fromLTRB(
                                                  8.0, 0.0, 8.0, 0.0),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  borderRadius: BorderRadius.all(
                                                      Radius.circular(10))),
                                            ),
                                          ),
                                        )),
                                    Expanded(
                                        flex: 4,
                                        child: SizedBox()),
                                  ],
                                ),
                              ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: BaseUtitiles.getheightofPercentage(context, 4)),
        ],
      ),
    );
  }
  Widget horizontalInput({
    required String label,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 5, top: 6),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: SizedBox(
              height: BaseUtitiles.getheightofPercentage(context, 4),
              child: TextField(
                controller: controller,
                readOnly: true,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 5),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


}
