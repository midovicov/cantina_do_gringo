import 'package:cantina_do_gringo/apppages/settings/settingsui.dart';
import 'package:cantina_do_gringo/apppages/stock/categoryui.dart';
import 'package:cantina_do_gringo/apppages/reports/reportsui.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'mainpagectrl.dart';

//firebase deploy --only hosting
class Mainpage extends StatelessWidget {
  final ctrl = Get.find<MainpageCtrl>();
  @override
  Widget build(BuildContext context) {
    final dateFormate = DateFormat('dd/MM/yyyy');
    final newdate = dateFormate.format(DateTime.now());

    final Time = dateFormate.add_Hms();
    final dayname = dayweek[DateTime.now().weekday - 1];
    final mytime = Time.format(DateTime.now());
    var width = MediaQuery.of(context).size.width;
    var bheight = MediaQuery.of(context).size.height;
    var height = bheight < width ? bheight / 2 : bheight;
    double padding = height / 32;

    // TODO: implement build

    return Scaffold(
      backgroundColor: const Color.fromRGBO(228, 26, 28, 1),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: Container(
          width: width,
          height: bheight,
          child: Column(
            children: [
              Expanded(
                flex: 6,
                child: Container(
                  width: width,
                  height: bheight / 2,
                  color: Colors.white,
                  child: width > bheight
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: InkWell(
                                onTap: () => Get.toNamed('/orderui'),
                                child: Container(
                                  width: width,

                                  child: Lottie.asset(
                                    'assets/images/cart.json',
                                    width: 300.w,
                                    height: 300.h,
                                    fit: BoxFit.contain,
                                  ),
                                  height: double.infinity,
                                  color: const Color.fromRGBO(29, 161, 242, 1),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(Reportsui()),
                                      child: Container(
                                        width: width,
                                        child: Lottie.asset(
                                          'assets/images/dollar.json',
                                          width: 300.w,
                                          height: 300.h,
                                          fit: BoxFit.contain,
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          1,
                                          45,
                                          71,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(Categoryui()),
                                      child: Container(
                                        width: width,
                                        child: Lottie.asset(
                                          'assets/images/fork.json',
                                          width: 300.w,
                                          height: 300.h,
                                          fit: BoxFit.contain,
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          165,
                                          0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(() => Settingsui()),
                                      child: Container(
                                        width: width,
                                        child: Lottie.asset(
                                          'assets/images/menu.json',
                                          width: 300.w,
                                          height: 300.h,
                                          fit: BoxFit.contain,
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          0,
                                          196,
                                          154,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Expanded(
                              flex: 1,
                              child: InkWell(
                                onTap: () => Get.toNamed('/orderui'),
                                child: Container(
                                  width: width,
                                  child: Lottie.asset(
                                    'assets/images/shopping.json',
                                    width: 300,
                                    height: 300,
                                    repeat: true,
                                    fit: BoxFit.contain,
                                    animate: true,
                                  ),
                                  height: double.infinity,
                                  color: const Color.fromRGBO(29, 161, 242, 1),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(Reportsui()),
                                      child: Container(
                                        width: width,
                                        child: Lottie.asset(
                                          'assets/images/dollar.json',
                                          width: 300,
                                          height: 300,
                                          repeat: true,
                                          fit: BoxFit.contain,
                                          animate: true,
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          1,
                                          45,
                                          71,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(Categoryui()),
                                      child: Container(
                                        width: width,
                                        child: Icon(
                                          Icons.food_bank_rounded,
                                          size: height / 8,
                                          color: Color.fromARGB(
                                            255,
                                            255,
                                            255,
                                            255,
                                          ),
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          255,
                                          165,
                                          0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => Get.to(() => Settingsui()),
                                      child: Container(
                                        width: width,
                                        child: Icon(
                                          CupertinoIcons.settings,
                                          size: height / 8,
                                          color: const Color.fromARGB(
                                            255,
                                            255,
                                            255,
                                            255,
                                          ),
                                        ),
                                        color: const Color.fromARGB(
                                          255,
                                          0,
                                          196,
                                          154,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  width: width,
                  height: 30.h,
                  color: xblue,
                  child: Row(
                    children: [
                      Image.asset('assets/images/gringo.png'),
                      SizedBox(width: 2.h),
                      Text(
                        'SYSTEM OF ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: xheight(context) > xwidth(context)
                              ? 6.sp
                              : 8.sp,
                        ),
                      ),
                      Text(
                        'CANTINA DO GRINGO ',
                        style: TextStyle(
                          color: xyellow,
                          fontSize: xheight(context) > xwidth(context)
                              ? 6.sp
                              : 8.sp,
                        ),
                      ),
                      Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            dayname,
                            style: TextStyle(
                              color: xyellow,
                              fontWeight: FontWeight.w900,
                              fontSize: xheight(context) > xwidth(context)
                                  ? 8
                                  : 10,
                            ),
                          ),
                          Text(
                            newdate,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: xheight(context) > xwidth(context)
                                  ? 4.sp
                                  : 6.sp,
                            ),
                          ),
                          Obx(
                            () => Text(
                              ctrl.Currenttime.string,
                              style: TextStyle(
                                color: xyellow,
                                fontSize: xheight(context) > xwidth(context)
                                    ? 4.sp
                                    : 6.sp,
                              ),
                            ),
                          ),
                        ],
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
