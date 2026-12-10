import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../app_theme/app_colors.dart';
import '../../../../commonpopup/worktype_alert.dart';
import '../../../../constants/ui_constant/icons_const.dart';
import '../../../../controller/bottomsheet_Controllers.dart';
import '../../../../controller/dailyentries_controller.dart';
import '../../../../controller/subcontcontroller.dart';
import '../../../../home/menu/daily_entries/company_nmr_attendance/statusalert.dart';
import '../../../../controller/auto_yrwise_no_controller.dart';
import '../../../../controller/company_nmr_controller.dart';
import '../../../../controller/companycontroller.dart';
import '../../../../controller/logincontroller.dart';
import '../../../../controller/projectcontroller.dart';
import '../../../../controller/sitecontroller.dart';
import '../../../../utilities/apiconstant.dart';
import '../../../../utilities/baseutitiles.dart';
import '../../../../utilities/common_date_fields.dart';
import '../../../../utilities/requestconstant.dart';

class Company_nmr_entryscreen extends StatefulWidget {
  final String heading;
  const Company_nmr_entryscreen({Key? key,required this.heading}) : super(key: key);

  @override
  State<Company_nmr_entryscreen> createState() =>
      _Company_nmr_entryscreenState();
}

class _Company_nmr_entryscreenState extends State<Company_nmr_entryscreen> {
  CompanyNmrAttendanceController companyNmrAttendanceController =
  Get.put(CompanyNmrAttendanceController());
  ProjectController projectController = Get.put(ProjectController());
  SiteController siteController = Get.put(SiteController());
  CompanyController companyController = Get.put(CompanyController());
  AutoYearWiseNoController autoYearWiseNoController =
  Get.put(AutoYearWiseNoController());
  LoginController loginController = Get.put(LoginController());
  BottomsheetControllers bottomsheetControllers =
  Get.put(BottomsheetControllers());
  SubcontractorController subcontractorController =
  Get.put(SubcontractorController());
  DailyEntriesController dailyEntriesController =
  Get.put(DailyEntriesController());

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    var duration = Duration(seconds: 0);
    Future.delayed(duration, () async {
      if (companyNmrAttendanceController.saveButton.value == RequestConstant.SUBMIT) {
        companyNmrAttendanceController.attendId = 0;
        companyNmrAttendanceController.Company_EntryDate.text = BaseUtitiles.initiateCurrentDateFormat();
        projectController.projectname.text = "--SELECT--";
        projectController.selectedProjectId.value = 0;
        siteController.Sitename.text = "--SELECT--";
        siteController.selectedsiteId.value = 0;
        subcontractorController.Subcontractorname.text = "--SELECT--";
        subcontractorController.selectedSubcontId.value = 0;
        dailyEntriesController.WorkTypeTextController.text = "NMR";
        dailyEntriesController.Nmr_Rate.value = RequestConstant.N;
        companyNmrAttendanceController.delete_cmpNmrdetTable();
        companyNmrAttendanceController.cmpNmr_getDbDetList.clear();
        companyNmrAttendanceController.Company_EntryRemarks.text = "";
        await autoYearWiseNoController.AutoYearWiseNo("COMPANY NMR");
        companyNmrAttendanceController.Company_EntryNo.text =
            autoYearWiseNoController.companyNMR_autoYrsWise.value;
      }

      else if(companyNmrAttendanceController.saveButton.value == RequestConstant.RESUBMIT || companyNmrAttendanceController.saveButton.value == RequestConstant.APPROVAL) {
        companyNmrAttendanceController.EditListApiValue.forEach((element) {
          companyNmrAttendanceController.attendId=element.id;
          companyNmrAttendanceController.Company_EntryNo.text=element.nmrLabourAttendanceNo.toString();
          companyNmrAttendanceController.Company_EntryDate.text=element.nmrLabourAttendanceDate;
          projectController.selectedProjectId.value=element.projectId;
          projectController.projectname.text=element.projectName.toString();
          siteController.selectedsiteId.value=element.siteId;
          siteController.Sitename.text=element.siteName.toString();
          subcontractorController.Subcontractorname.text = element.subContractorName.toString();
          subcontractorController.selectedSubcontId.value = element.subContractorId;
          dailyEntriesController.WorkTypeTextController.text = element.workType! == "N" ? "NMR" : element.workType! == "R" ? "Rate" : "";
          dailyEntriesController.Nmr_Rate.value = element.workType!;
          companyNmrAttendanceController.Company_EntryRemarks.text=element.remarks.toString();
        });
      }
      if (!mounted) return;

      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Form(
        key: _formkey,
        child: Scaffold(
          backgroundColor: Setmybackground,
          bottomNavigationBar: Container(
            height: BaseUtitiles.getheightofPercentage(context, 4),
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: InkWell(
                    child: Container(
                      margin: const EdgeInsets.only(left: 20, right: 20),
                      height:
                      BaseUtitiles.getheightofPercentage(context, 4),
                      decoration: BoxDecoration(
                        borderRadius:
                        const BorderRadius.all(Radius.circular(10)),
                        color: Colors.white,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Reset",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                            color: Theme.of(context).primaryColor
                        ),
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        ResetAlert(context);
                      });
                    },
                  ),
                ),
                Expanded(
                  child: InkWell(
                    child: Container(
                        margin: const EdgeInsets.only(left: 20, right: 20),
                        height:
                        BaseUtitiles.getheightofPercentage(context, 4),
                        decoration: BoxDecoration(
                            borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                            color: Theme.of(context).primaryColor
                        ),
                        alignment: Alignment.center,
                        child: Obx(() => Text(
                          companyNmrAttendanceController.saveButton.value,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: RequestConstant.Lable_Font_SIZE,
                              color:
                              Colors.white
                          ),
                        ))),
                    onTap: () async {
                      if (_formkey.currentState!.validate()) {
                        _formkey.currentState!.save();
                        if(companyNmrAttendanceController
                            .cmpNmr_getDbDetList.value.isEmpty)
                        {
                          BaseUtitiles.showToast("Please add labour details");
                        }else{
                          SubmitAlert(context);
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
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
                                  fontSize: companyNmrAttendanceController.saveButton.value == RequestConstant.APPROVAL ? 16 : RequestConstant.Heading_Font_SIZE,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          TextButton(
                              onPressed: () async {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Back",
                                style:
                                TextStyle(color: Colors.grey, fontSize: 18),
                              ))
                        ],
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            readOnly: true,
                            controller:
                            companyNmrAttendanceController.Company_EntryNo,
                            cursorColor: Colors.black,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              labelText: "Attendance No",
                              labelStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: RequestConstant.Lable_Font_SIZE),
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
                    CommonDateFields(
                      date1: CommonDateFieldConfig(
                        title: "Date",
                        value: companyNmrAttendanceController
                            .Company_EntryDate.text,
                        controller: companyNmrAttendanceController
                            .Company_EntryDate,
                        selectable: true,
                        initialDate: DateTime.tryParse(
                          companyNmrAttendanceController
                              .Company_EntryDate.text,
                        ) ??
                            DateTime.now(),
                        firstDate: (loginController.user.value.userType == "S"
                            ? DateTime.now().subtract(const Duration(days: 1))
                            : DateTime(2000)),
                        lastDate: DateTime.now(),
                        onChanged: (date) {
                          setState(() {
                            companyNmrAttendanceController
                                .Company_EntryDate.text =
                                CommonDateUtils.formatApiDate(date);
                          });
                        },
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            autovalidateMode:
                            AutovalidateMode.always,
                            readOnly: true,
                            controller: projectController.projectname,
                            cursorColor: Colors.black,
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
                              if (companyNmrAttendanceController
                                  .saveButton.value ==
                                  RequestConstant.SUBMIT) {
                                await projectController.getProjectList();
                                bottomsheetControllers.ProjectName(context,
                                    projectController.getdropDownvalue.value);
                              }
                            },
                            validator: (value) {
                              if (value!.isEmpty ||
                                  value == "--Select--" ||
                                  value == "--SELECT--") {
                                return '\u26A0 ${RequestConstant.VALIDATE}';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            autovalidateMode:
                            AutovalidateMode.always,
                            readOnly: true,
                            controller: siteController.Sitename,
                            cursorColor: Colors.black,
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
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 8),
                                  child: ConstIcons.siteName),
                            ),
                            onTap: () async {
                              if (companyNmrAttendanceController
                                  .saveButton.value ==
                                  RequestConstant.SUBMIT) {
                                bottomsheetControllers.SiteName(context,
                                    siteController.getSiteDropdownvalue.value);
                              }
                            },
                            validator: (value) {
                              if (value!.isEmpty ||
                                  value == "--Select--" ||
                                  value == "--SELECT--") {
                                return '\u26A0 ${RequestConstant.VALIDATE}';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            autovalidateMode:
                            AutovalidateMode.always,
                            readOnly: true,
                            controller:
                            subcontractorController.Subcontractorname,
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
                            onTap: () {
                              if (companyNmrAttendanceController
                                  .saveButton.value ==
                                  RequestConstant.SUBMIT) {
                                bottomsheetControllers.SubcontractorName(
                                    context,
                                    subcontractorController
                                        .getdropDownvalue.value);
                              }
                            },
                            validator: (value) {
                              if (value!.isEmpty ||
                                  value == "--Select--" ||
                                  value == "--SELECT--") {
                                return '\u26A0 ${RequestConstant.VALIDATE}';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            readOnly: true,
                            autovalidateMode:
                            AutovalidateMode.always,
                            controller:
                            dailyEntriesController.WorkTypeTextController,
                            cursorColor: Colors.black,
                            style: const TextStyle(color: Colors.black),
                            decoration: const InputDecoration(
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              labelText: "Work Type",
                              labelStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: RequestConstant.Lable_Font_SIZE),
                              prefixIconConstraints:
                              BoxConstraints(minWidth: 0, minHeight: 0),
                              prefixIcon: Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 8),
                                  child: ConstIcons.types),
                            ),
                            validator: (value) {
                              if (value!.isEmpty ||
                                  value == "--Select--" ||
                                  value == "--SELECT--") {
                                return '\u26A0 ${RequestConstant.VALIDATE}';
                              }
                              return null;
                            },
                            onTap: () {
                              if (companyNmrAttendanceController
                                  .saveButton.value ==
                                  RequestConstant.SUBMIT) {
                                showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return const WorkTypeAlert();
                                    });
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    Container(
                      margin:
                      const EdgeInsets.only(top: 2, left: 10, right: 10),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          side:
                          const BorderSide(color: Colors.white70, width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 3, left: 10, bottom: 5),
                          child: TextFormField(
                            autovalidateMode:
                            AutovalidateMode.always,
                            readOnly: false,
                            controller: companyNmrAttendanceController
                                .Company_EntryRemarks,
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
                            // validator: (value) {
                            //   if (value!.isEmpty) {
                            //     return '\u26A0 ${RequestConstant.VALIDATE}';
                            //   }
                            //   return null;
                            // },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                        height: BaseUtitiles.getheightofPercentage(context, 1)),
                    Center(
                      child: SizedBox(
                        width: 220, // Fixed width
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Setmybackground,
                          ),
                          onPressed: () async {
                            if (_formkey.currentState!.validate()) {
                              companyNmrAttendanceController.getLabourList(
                                  context,
                                  subcontractorController
                                      .selectedSubcontId.value);
                            }
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add,
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Add Labour Details",
                                style: TextStyle(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Obx(() => Visibility(
                  visible: companyNmrAttendanceController
                      .cmpNmr_getDbDetList.value.isEmpty
                      ? false
                      : true,
                  child: Container(
                    height: BaseUtitiles.getheightofPercentage(context, 95),
                    child: DraggableScrollableSheet(
                      minChildSize: 0.1,
                      maxChildSize: 0.9,
                      initialChildSize: 0.3,
                      builder: (BuildContext context,
                          ScrollController scrollController) {
                        return Container(
                          decoration: const BoxDecoration(
                            color: Setmybackground,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(40.0),
                              topRight: Radius.circular(40.0),
                            ),
                          ),
                          child: Stack(
                            children: [
                              Container(
                                  height:
                                  MediaQuery.of(context).size.height * 1,
                                  width: MediaQuery.of(context).size.width,
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    child: Column(
                                      children: [
                                        Container(
                                            margin: EdgeInsets.only(top: 10),
                                            child: ListDetails(
                                                context, scrollController)),
                                      ],
                                    ),
                                  )),
                              IgnorePointer(
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(40.0),
                                      topRight: Radius.circular(40.0),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(
                                            top: 20, bottom: 20),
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
                  ))),
            ],
          ),
        ),
      ),
    );
  }

  Future ResetAlert(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alert!'),
        content: const Text('Are you sure to Reset?'),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Cancel",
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
                          companyNmrAttendanceController.saveButton.value=RequestConstant.SUBMIT;
                          companyNmrAttendanceController.attendId = 0;
                          companyNmrAttendanceController.Company_EntryDate.text =
                              BaseUtitiles.initiateCurrentDateFormat();
                          projectController.projectname.text = "--SELECT--";
                          projectController.selectedProjectId.value = 0;
                          siteController.Sitename.text = "--SELECT--";
                          siteController.selectedsiteId.value = 0;
                          subcontractorController.Subcontractorname.text = "--SELECT--";
                          subcontractorController.selectedSubcontId.value = 0;
                          dailyEntriesController.WorkTypeTextController.text = "NMR";
                          dailyEntriesController.Nmr_Rate.value = RequestConstant.N;
                          companyNmrAttendanceController.delete_cmpNmrdetTable();
                          companyNmrAttendanceController.cmpNmr_getDbDetList.clear();
                          companyNmrAttendanceController.Company_EntryRemarks.text = "";
                          await autoYearWiseNoController.AutoYearWiseNo("COMPANY NMR");
                          companyNmrAttendanceController.Company_EntryNo.text =
                              autoYearWiseNoController.companyNMR_autoYrsWise.value;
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

  Future SubmitAlert(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alert!'),
        content: Text( 'Are you sure to ${companyNmrAttendanceController.saveButton.value}?'),
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: RequestConstant.Lable_Font_SIZE,
                        ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    color: Colors.grey.shade400,
                    width: 5,
                    thickness: 2,
                    indent: 15,
                    endIndent: 15,
                  ),
                  Expanded(
                    child: StatefulBuilder(
                      builder: (context, setState) => TextButton(
                        onPressed: () async {
                          await companyNmrAttendanceController
                              .getcmpNMRTablesDatas();
                          if (await BaseUtitiles.checkNetworkAndShowLoader(context)) {
                            await companyNmrAttendanceController
                                .SaveAPI(
                              context,
                              companyNmrAttendanceController.attendId,
                            );
                          }
                        },
                        child: Text(
                          companyNmrAttendanceController.saveButton.value,
                          style: TextStyle(
                            color:  Theme.of(context).primaryColor,
                            // Change color when disabled
                            fontWeight: FontWeight.bold,
                            fontSize: RequestConstant.Lable_Font_SIZE,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget ListDetails(BuildContext context, ScrollController scrollController) {

    final primaryColor = Theme.of(context).primaryColor;

    InputDecoration fieldDecoration() {
      return InputDecoration(
        filled: true,
        fillColor: primaryColor.withOpacity(0.035),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 8,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: primaryColor.withOpacity(0.50),
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: primaryColor,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
      );
    }

    Widget horizontalInput({
      required String label,
      required Widget field,
      double labelWidth = 58,
    }) {
      return Row(
        children: [
          SizedBox(
            width: labelWidth,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(child: field),
        ],
      );
    }

    Widget inputField({
      required TextEditingController controller,
      bool readOnly = false,
      bool numeric = false,
      VoidCallback? onTap,
      ValueChanged<String>? onChanged,
    }) {
      return SizedBox(
        height: 30,
        child: TextField(
          readOnly: readOnly,
          controller: controller,
          cursorColor: primaryColor,
          textAlign: TextAlign.center,
          keyboardType: numeric
              ? (Platform.isAndroid
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text)
              : TextInputType.multiline,
          inputFormatters: numeric
              ? [
            TextInputFormatter.withFunction((oldValue, newValue) {
              return RegExp(r'^\d*\.?\d{0,2}$')
                  .hasMatch(newValue.text)
                  ? newValue
                  : oldValue;
            }),
          ]
              : [],
          decoration: fieldDecoration(),
          style: TextStyle(
            color: Colors.black87,
            fontSize: RequestConstant.ALERT_Font_SIZE,
          ),
          onTap: onTap,
          onChanged: onChanged,
        ),
      );
    }

    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        children: [
          SizedBox(
            height: BaseUtitiles.getheightofPercentage(context, 2),
          ),

          Container(
            height: MediaQuery.of(context).size.height * 0.79,
            child: Obx(
                  () => ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: companyNmrAttendanceController
                    .cmpNmr_getDbDetList.value.length,
                itemBuilder: (BuildContext context, int index) {

                  companyNmrAttendanceController.textControllersInitiate();

                  final item = companyNmrAttendanceController
                      .cmpNmr_getDbDetList.value[index];

                  return Container(
                    margin: const EdgeInsets.only(
                      left: 5,
                      right: 5,
                      bottom: 10,
                    ),
                    child: Card(
                      elevation: 2,
                      color: Colors.white,
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: primaryColor.withOpacity(0.15),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [

                            // LABOUR HEADER
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.055),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.labourName.toString(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                            RequestConstant.ALERT_Font_SIZE,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          item.categaryName.toString(),
                                          style: TextStyle(
                                            fontSize: RequestConstant
                                                .Dropdown_Font_SIZE,
                                            color: primaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  if (!AppClient.isRishi)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 9,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withOpacity(0.07),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        "₹ ${item.wages}",
                                        style: const TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),

                                  const SizedBox(width: 8),

                                  InkWell(
                                    borderRadius: BorderRadius.circular(20),
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(12),
                                            ),
                                            title: const Text(
                                              RequestConstant
                                                  .DO_YOU_WANT_DELETE,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            actions: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: TextButton(
                                                      onPressed: () {
                                                        Navigator.pop(
                                                            dialogContext);
                                                      },
                                                      child: const Text(
                                                        "Cancel",
                                                        style: TextStyle(
                                                          color: Colors.grey,
                                                          fontWeight:
                                                          FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: TextButton(
                                                      onPressed: () {
                                                        companyNmrAttendanceController
                                                            .deleteParticularList(
                                                            item);

                                                        companyNmrAttendanceController
                                                            .cmpNmr_getDbDetList
                                                            .remove(item);

                                                        companyNmrAttendanceController
                                                            .getcmpNMRTablesDatas();

                                                        Navigator.pop(
                                                            dialogContext);
                                                      },
                                                      child: const Text(
                                                        "Delete",
                                                        style: TextStyle(
                                                          color: Colors.red,
                                                          fontWeight:
                                                          FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    child: const Padding(
                                      padding: EdgeInsets.all(3),
                                      child: Icon(
                                        Icons.delete_outline,
                                        color: Colors.red,
                                        size: 22,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 12),

                            // STATUS + WAGES / OT HOURS
                            Row(
                              children: [
                                Expanded(
                                  child: horizontalInput(
                                    label: "Status",
                                    field: inputField(
                                      controller:
                                      companyNmrAttendanceController
                                          .statusText[index],
                                      readOnly: true,
                                      onTap: () async {
                                        await companyNmrAttendanceController
                                            .getLabourStatusList();

                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return StatusAlert(
                                              value: companyNmrAttendanceController
                                                  .cmpNmr_getDbDetList
                                                  .value[index]
                                                  .labourId,
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: AppClient.isRishi
                                      ? horizontalInput(
                                    label: "Wages",
                                    field: inputField(
                                      controller: TextEditingController(
                                        text: item.wages.toString(),
                                      ),
                                      readOnly: true,
                                      numeric: true,
                                    ),
                                  )
                                      : horizontalInput(
                                    label: "OT Hrs",
                                    field: inputField(
                                      controller:
                                      companyNmrAttendanceController
                                          .oThrsText[index],
                                      numeric: true,
                                      onChanged: (value) {
                                        companyNmrAttendanceController
                                            .updateDBTables();
                                      },
                                      onTap: () {
                                        final controller =
                                        companyNmrAttendanceController
                                            .oThrsText[index];

                                        if (controller.text == "0.0" ||
                                            controller.text == "0") {
                                          controller.clear();
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // MORNING OT + EVENING OT
                            if (AppClient.isRishi) ...[
                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  Expanded(
                                    child: horizontalInput(
                                      label: "Mrg OT\n(Hrs)",
                                      field: inputField(
                                        controller:
                                        companyNmrAttendanceController
                                            .mrgOThrsText[index],
                                        numeric: true,
                                        onChanged: (value) {
                                          companyNmrAttendanceController
                                              .updateDBTables();
                                        },
                                        onTap: () {
                                          final controller =
                                          companyNmrAttendanceController
                                              .mrgOThrsText[index];

                                          if (controller.text == "0.0" ||
                                              controller.text == "0") {
                                            controller.clear();
                                          }
                                        },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: horizontalInput(
                                      label: "Evg OT\n(Hrs)",
                                      field: inputField(
                                        controller:
                                        companyNmrAttendanceController
                                            .evgOThrsText[index],
                                        numeric: true,
                                        onChanged: (value) {
                                          companyNmrAttendanceController
                                              .updateDBTables();
                                        },
                                        onTap: () {
                                          final controller =
                                          companyNmrAttendanceController
                                              .evgOThrsText[index];

                                          if (controller.text == "0.0" ||
                                              controller.text == "0") {
                                            controller.clear();
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],

                            const SizedBox(height: 12),

                            // REMARKS
                            horizontalInput(
                              label: "Remarks",
                              labelWidth: 65,
                              field: inputField(
                                controller: companyNmrAttendanceController
                                    .remarksText[index],
                                onChanged: (value) {
                                  companyNmrAttendanceController
                                      .updateDBTables();
                                },
                              ),
                            ),

                            const SizedBox(height: 3),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
