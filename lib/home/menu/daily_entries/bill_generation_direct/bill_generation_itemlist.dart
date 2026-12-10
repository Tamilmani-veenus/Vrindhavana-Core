import 'dart:io';

import 'package:flutter/services.dart';

import '../../../../constants/ui_constant/icons_const.dart';
import '../../../../controller/billgenerationdirect_controller.dart';
import '../../../../controller/subcontcontroller.dart';
import '../../../../utilities/requestconstant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utilities/baseutitiles.dart';
import 'bill_generation_deduction.dart';

class Bill_Generation_Itemlist extends StatefulWidget {
  const Bill_Generation_Itemlist({Key? key}) : super(key: key);

  @override
  State<Bill_Generation_Itemlist> createState() =>
      _Bill_Generation_ItemlistState();
}

class _Bill_Generation_ItemlistState extends State<Bill_Generation_Itemlist> {
  BillGenerationDirectController billGenerationDirectController =
      Get.put(BillGenerationDirectController());
  SubcontractorController subcontractorController =
  Get.put(SubcontractorController());

  @override
  void initState() {
    super.initState();
  }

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
      child: SafeArea(
        top: false,
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                const SizedBox(height: 40),

                Container(
                  margin: const EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Bill Generation Direct Item Lists",
                        style: TextStyle(
                            fontSize: RequestConstant.Heading_Font_SIZE,
                            fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Back",
                            style: TextStyle(color: Colors.grey, fontSize: 18),
                          ))
                    ],
                  ),
                ),

                Container(
                  margin: const EdgeInsets.only(top: 10, left: 10, right: 10),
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
                        controller: billGenerationDirectController.itemDescController,
                        cursorColor: Colors.black,
                        readOnly: subcontractorController.selectedWorkOrderId.value!=0,
                        style: const TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          labelText: "Description",
                          labelStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: RequestConstant.Lable_Font_SIZE),
                          prefixIconConstraints:
                              BoxConstraints(minWidth: 0, minHeight: 0),
                          prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 8),
                              child: ConstIcons.Description),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return '\u26A0 Enter user name';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),

                Container(
                  margin: const EdgeInsets.only(top: 5),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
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
                                textCapitalization: TextCapitalization.characters,
                                controller: billGenerationDirectController
                                    .itemUnitController,
                                cursorColor: Colors.black,
                                readOnly: subcontractorController.selectedWorkOrderId.value!=0,
                                style: const TextStyle(color: Colors.black),
                                decoration: const InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                  labelText: "Unit",
                                  labelStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize:
                                          RequestConstant.Lable_Font_SIZE),
                                  prefixIconConstraints:
                                      BoxConstraints(minWidth: 0, minHeight: 0),
                                  prefixIcon: Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 8),
                                      child: ConstIcons.unit),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return '\u26A0 Enter user name';
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  billGenerationDirectController.itemUnitController.value =
                                      TextEditingValue(
                                        text: value.toUpperCase(),
                                        selection: TextSelection.collapsed(
                                          offset: value.length,
                                        ),
                                      );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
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
                                keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                        ? newValue
                                        : oldValue;
                                  }),
                                ],
                                controller: billGenerationDirectController
                                    .itemQuantityController,
                                cursorColor: Colors.black,
                                readOnly: subcontractorController.selectedWorkOrderId.value!=0,
                                style: const TextStyle(color: Colors.black),
                                decoration: const InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                  labelText: "Quantity",
                                  labelStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize:
                                          RequestConstant.Lable_Font_SIZE),
                                  prefixIconConstraints:
                                      BoxConstraints(minWidth: 0, minHeight: 0),
                                  prefixIcon: Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 8),
                                      child: ConstIcons.quantity),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return '\u26A0 Enter user name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          margin: const EdgeInsets.only(left: 10, right: 10),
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
                                keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                        ? newValue
                                        : oldValue;
                                  }),
                                ],
                                controller: billGenerationDirectController
                                    .itemRateController,
                                readOnly: subcontractorController.selectedWorkOrderId.value!=0,                                cursorColor: Colors.black,
                                style: const TextStyle(color: Colors.black),
                                decoration: const InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                  labelText: "Rate",
                                  labelStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize:
                                          RequestConstant.Lable_Font_SIZE),
                                  prefixIconConstraints:
                                      BoxConstraints(minWidth: 0, minHeight: 0),
                                  prefixIcon: Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 8),
                                      child: ConstIcons.rate),
                                ),
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return '\u26A0 Enter user name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      child: Container(
                        margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                        height: BaseUtitiles.getheightofPercentage(context, 4),
                        width: BaseUtitiles.getWidthtofPercentage(context, 15),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          color:  Theme.of(context).primaryColor
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "ADD",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: RequestConstant.Lable_Font_SIZE,
                              color: Colors.white
                          ),
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          if (billGenerationDirectController.itemDescController.text == "" ||
                              billGenerationDirectController.itemUnitController.text ==
                                  "" ||
                              billGenerationDirectController.itemUnitController.text ==
                                  "0.0" ||
                              billGenerationDirectController.itemUnitController.text ==
                                  "0" ||
                              billGenerationDirectController
                                      .itemQuantityController.text ==
                                  "" ||
                              billGenerationDirectController
                                      .itemQuantityController.text ==
                                  "0.0" ||
                              billGenerationDirectController
                                      .itemQuantityController.text ==
                                  "0" ||
                              billGenerationDirectController
                                      .itemRateController.text ==
                                  "" ||
                              billGenerationDirectController
                                      .itemRateController.text ==
                                  "0.0" ||
                              billGenerationDirectController
                                      .itemRateController.text ==
                                  "0") {
                          } else {
                            billGenerationDirectController
                                .billgen_itemlist_SaveTable();
                            billGenerationDirectController
                                .getItemlistTablesDatas();
                            billGenerationDirectController
                                .itemDescController.text = "";
                            billGenerationDirectController
                                .itemUnitController.text = "";
                            billGenerationDirectController
                                .itemQuantityController.text = "";
                            billGenerationDirectController
                                .itemRateController.text = "";
                          }
                        });
                      },
                    ),
                  ],
                ),

                Obx(() => Visibility(
                    visible: billGenerationDirectController.ItemGetTableListdata.value.isEmpty
                        ? false
                        : true,
                    child: Listdetails())),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            height: BaseUtitiles.getheightofPercentage(context, 4),
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[



                InkWell(
                  child: Container(
                    margin: const EdgeInsets.only(left: 20, right: 20),
                    width: BaseUtitiles.getWidthtofPercentage(context, 25),
                    height: BaseUtitiles.getheightofPercentage(context, 4),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      color:  Theme.of(context).primaryColor
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "NEXT",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: RequestConstant.Lable_Font_SIZE,
                          color:  Colors.white
                             ),
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>  Bill_Generation_direct_deduction()));
                    });
                  },
                ),

                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget Listdetails() {
    return Container(
      width: BaseUtitiles.getWidthtofPercentage(context, 100),
      margin: const EdgeInsets.only(
        top: 10,
        left: 5,
        right: 5,
      ),
      height: BaseUtitiles.getheightofPercentage(context, 58),
      child: ListView.builder(
        itemCount: billGenerationDirectController.ItemGetTableListdata.value.length,
        padding: EdgeInsets.zero,
        itemBuilder: (BuildContext context, int index) {
          billGenerationDirectController.ItemListTextInitiate();
          return Card(
            color: Colors.white,
            elevation: 3,
            margin: const EdgeInsets.all(3),
            child: Column(
              children: <Widget>[
                Container(
                  margin: const EdgeInsets.only(top: 0, left: 0, right: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                  // decoration: BoxDecoration(
                  //   color: Theme.of(context).primaryColor.withOpacity(0.05),
                  //   borderRadius: BorderRadius.circular(8),
                  // ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          billGenerationDirectController
                              .ItemGetTableListdata.value[index].Name
                              .toString(),
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      if (subcontractorController.selectedWorkOrderId.value == 0)
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                title: const Text(
                                  RequestConstant.DO_YOU_WANT_DELETE,
                                  style: TextStyle(fontSize: 16),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(dialogContext);
                                    },
                                    child: const Text(
                                      "Cancel",
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      billGenerationDirectController
                                          .deleteByIditemlistTableable(
                                        billGenerationDirectController
                                            .ItemGetTableListdata.value[index],
                                      );

                                      billGenerationDirectController
                                          .ItemGetTableListdata.value
                                          .removeAt(index);

                                      await billGenerationDirectController
                                          .getItemlistTablesDatas();

                                      Navigator.pop(dialogContext);
                                    },
                                    child: const Text(
                                      "Delete",
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.08),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                              size: 19,
                            ),
                          ),
                        )
                      else
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "Bal Bill Qty: ${billGenerationDirectController.ItemGetTableListdata.value[index].balanceBillQty}",
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 0, left: 10, right: 10, bottom: 12),
                  child: Row(
                    children: <Widget>[
                      const Expanded(
                        flex: 4,
                        child: Text(
                          "Unit",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Expanded(
                          flex: 6,
                          child: SizedBox(
                            height: BaseUtitiles.getheightofPercentage(context, 4),
                            child: TextFormField(
                                readOnly: subcontractorController.selectedWorkOrderId.value!=0,
                                controller: billGenerationDirectController.itemlist_ListUnitsController[index],
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.black),
                                cursorColor: Colors.black,
                                decoration: InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: const EdgeInsets.fromLTRB(5.0, 0.0, 5.0, 0.0),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                ),
                                onChanged: (value) {}),
                          )),
                      const Expanded(
                        flex: 6,
                        child: Center(
                          child: Text(
                            "Qty",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      Expanded(
                          flex: 6,
                          child: SizedBox(
                            height: BaseUtitiles.getheightofPercentage(context, 4),
                            child: TextFormField(
                                onTap: (){
                                  if(billGenerationDirectController.itemlist_ListQtyController[index].text != "" && billGenerationDirectController.itemlist_ListQtyController[index].text != "0" && billGenerationDirectController.itemlist_ListQtyController[index].text != "0.0"){
                                    return;
                                  } else {
                                      billGenerationDirectController.itemlist_ListQtyController[index].text = "";
                                  }
                                },
                                controller: billGenerationDirectController.itemlist_ListQtyController[index],
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.black),
                                cursorColor: Colors.black,
                                keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                        ? newValue
                                        : oldValue;
                                  }),
                                ],
                                decoration: InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: const EdgeInsets.fromLTRB(5.0, 0.0, 5.0, 0.0),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                ),
                              onChanged: (value) async {
                                await billGenerationDirectController.itemListclickChanged();
                              }),
                          )),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 5, left: 10, right: 10, bottom: 12),
                  child: Row(
                    children: <Widget>[
                      const Expanded(
                        flex: 4,
                        child: Text(
                          "Rate",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Expanded(
                          flex: 6,
                          child: SizedBox(
                            height: BaseUtitiles.getheightofPercentage(context, 4),
                            child: TextFormField(
                                readOnly: subcontractorController.selectedWorkOrderId.value!=0,
                                onTap: (){
                                  if(billGenerationDirectController.itemlist_ListRateController[index].text != "" && billGenerationDirectController.itemlist_ListRateController[index].text != "0" && billGenerationDirectController.itemlist_ListRateController[index].text != "0.0"){
                                    return;
                                  } else {
                                      billGenerationDirectController.itemlist_ListRateController[index].text = "";
                                  }
                                },
                                controller: billGenerationDirectController.itemlist_ListRateController[index],
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.black),
                                cursorColor: Colors.black,
                                keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                        ? newValue
                                        : oldValue;
                                  }),
                                ],
                                decoration: InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: const EdgeInsets.fromLTRB(5.0, 0.0, 5.0, 0.0),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                ),
                              onChanged: (value) async {
                                await billGenerationDirectController.itemListclickChanged();
                              }),
                          )),
                      const Expanded(
                        flex: 6,
                        child: Center(
                          child: Text(
                            "Amt",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      Expanded(
                          flex: 6,
                          child: SizedBox(
                            height:
                                BaseUtitiles.getheightofPercentage(context, 4),
                            child: TextField(
                                readOnly: true,
                                controller: billGenerationDirectController.itemlist_ListAmtController[index],
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.black),
                                cursorColor: Colors.black,
                                keyboardType: Platform.isAndroid ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,

                                inputFormatters: [
                                  TextInputFormatter.withFunction((oldValue, newValue) {
                                    return RegExp(r'^\d*\.?\d{0,2}$').hasMatch(newValue.text)
                                        ? newValue
                                        : oldValue;
                                  }),
                                ],
                                decoration: InputDecoration(
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  contentPadding: const EdgeInsets.fromLTRB(5.0, 0.0, 5.0, 0.0),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Theme.of(context).primaryColor),
                                      borderRadius: const BorderRadius.all(Radius.circular(10))),
                                ),
                                onChanged: (value) {}),
                          )),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
