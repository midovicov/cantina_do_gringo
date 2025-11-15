import 'package:cantina_do_gringo/apppages/contas/contasui.dart';
import 'package:cantina_do_gringo/apppages/custos%20operacionais/opercionaisui.dart';
import 'package:cantina_do_gringo/apppages/orders/ordersui.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasui.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/showDespesasctrl.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/showDspesasreportui.dart';
import 'package:cantina_do_gringo/apppages/stock/categoryui.dart';
import 'package:cantina_do_gringo/mainpage/mainpageui.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../reports/reports of sales/salesui.dart';

class Settingsui extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: xwidth(context),
          height: xheight(context),
          color: const Color.fromARGB(255, 255, 255, 255),
          child: ListView(
            physics: BouncingScrollPhysics(),
            children: [
              thecontainer(
                thename: 'THE BILLS',
                theicon: 'assets/images/contas.png',
                thevoid: () => Get.to(() => Contasui()),
              ),
              thecontainer(
                thename: 'Reports of Sales',
                theicon: 'assets/images/in.png',
                thevoid: () => Get.to(() => Salesui()),
              ),
              thecontainer(
                thename: 'Reports of expenses',
                theicon: 'assets/images/out.png',
                thevoid: () => Get.to(() => Showdspesasreportui()),
              ),
              thecontainer(
                thename: 'THE STORAGE',
                theicon: 'assets/images/storage.png',
                thevoid: () => Get.to(() => Categoryui()),
              ),
              thecontainer(
                thename: 'NEW ORDER',
                theicon: 'assets/images/casher.png',
                thevoid: () => Get.toNamed("/orderui"),
              ),

              thecontainer(
                thename: 'Add New Expense',
                theicon: 'assets/images/out.png',
                thevoid: () => Get.to(() => Adddespesasui()),
              ),
              thecontainer(
                thename: 'OPEX',
                theicon: 'assets/images/out.png',
                thevoid: () => Get.to(() => Opercionaisui()),
              ),

              thecontainer(
                thename: ' The Home Page',
                theicon: 'assets/images/gringo.png',
                thevoid: () => Get.toNamed('/main'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class thecontainer extends StatelessWidget {
  final String thename;
  final String theicon;
  final VoidCallback thevoid;
  thecontainer({
    required this.thename,
    required this.theicon,
    required this.thevoid,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: REdgeInsets.all(8),
      child: Container(
        width: xwidth(context),
        height: 80.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: twitter,
        ),
        child: InkWell(
          onTap: thevoid,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.centerLeft,
                  height: xheight(context),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: xyellow,
                  ),

                  child: Padding(
                    padding: REdgeInsets.all(8),
                    child: Text(
                      thename,
                      style: TextStyle(
                        letterSpacing: 2.w,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: REdgeInsets.all(8.0),
                child: Image.asset(theicon, fit: BoxFit.contain),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
