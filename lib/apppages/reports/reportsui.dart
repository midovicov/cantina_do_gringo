import 'package:cantina_do_gringo/apppages/orders/ordersui.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasctrl.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasui.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/showDspesasreportui.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20sales/salesui.dart';
import 'package:cantina_do_gringo/mainpage/mainpageui.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../stock/categoryui.dart';

class Reportsui extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        height: xheight(context),
        width: xwidth(context),
        child: xwidth(context) > xheight(context)
            ? Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: design(
                            inkwellAddpress: () => Get.toNamed('/orderui'),
                            inkwellshowpress: () => Get.to(() => Salesui()),
                            image: 'assets/images/in.png',
                            name: 'vendas'.toUpperCase(),
                            containrcolor: twitter,
                            inkwellonpress: () => Get.to(() => Salesui()),
                          ),
                        ),
                        SizedBox(height: 20),
                        Expanded(
                          child: design(
                            inkwellAddpress: () => Get.to(Adddespesasui()),
                            inkwellshowpress: () =>
                                Get.to(Showdspesasreportui()),
                            image: 'assets/images/out.png',
                            name: 'despesas'.toUpperCase(),
                            containrcolor: xcolor,
                            inkwellonpress: () => Get.to(Showdspesasreportui()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: xwidth(context),
                    height: xheight(context) / 10,
                    color: const Color.fromARGB(248, 0, 0, 0),
                    child: Row(
                      children: [
                        InkWell(
                          child: Image.asset('assets/images/gringo.png'),
                          onTap: () => Get.toNamed('/main'),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: design(
                            inkwellAddpress: () => Get.toNamed('/orderui'),
                            inkwellshowpress: () => Get.to(Salesui()),
                            image: 'assets/images/in.png',
                            name: 'vendas'.toUpperCase(),
                            containrcolor: twitter,
                            inkwellonpress: () => Get.to(() => Salesui()),
                          ),
                        ),
                        SizedBox(height: 20),
                        Expanded(
                          child: design(
                            inkwellAddpress: () => Get.to(Adddespesasui()),
                            inkwellshowpress: () =>
                                Get.to(Showdspesasreportui()),
                            image: 'assets/images/out.png',
                            name: 'despesas'.toUpperCase(),
                            containrcolor: xcolor,
                            inkwellonpress: () => Get.to(Showdspesasreportui()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: xwidth(context),
                    height: xheight(context) / 10,
                    color: const Color.fromARGB(248, 134, 241, 255),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Get.toNamed('/main');
                          },

                          child: Image.asset('assets/images/gringo.png'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class design extends StatelessWidget {
  final String name;
  final String image;
  final Color containrcolor;
  final VoidCallback inkwellonpress;
  final VoidCallback inkwellshowpress;
  final VoidCallback inkwellAddpress;
  design({
    required this.image,
    required this.name,
    required this.containrcolor,
    required this.inkwellonpress,
    required this.inkwellAddpress,
    required this.inkwellshowpress,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return InkWell(
      onTap: inkwellonpress,

      child: DefaultTextStyle(
        style: TextStyle(color: Colors.white),
        child: Container(
          height: xheight(context),
          width: xwidth(context),
          color: containrcolor,
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: Image.asset(image, fit: BoxFit.fitHeight),
              ),
              SizedBox(height: 20),

              Expanded(
                flex: 1,
                child: Container(
                  height: xheight(context),
                  width: xwidth(context),
                  color: xyellow,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: inkwellshowpress,
                          child: Container(
                            color: xteal,
                            height: xheight(context),
                            child: Center(child: Text('SHOW ${name}')),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: inkwellAddpress,
                          child: Container(
                            color: xpurple,
                            height: xheight(context),
                            child: Center(child: Text('ADD ${name}')),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
