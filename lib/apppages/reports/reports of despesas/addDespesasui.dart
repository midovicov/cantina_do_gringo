import 'dart:ui_web';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasctrl.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Adddespesasui extends StatelessWidget {
  Adddespesasctrl ctrl = Get.put(Adddespesasctrl());
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: xwidth(context),
          height: xheight(context),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: xwidth(context),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () =>
                                      ctrl.onwhichone(chooseone: ctrl.Amount),
                                  Label: 'Amount',
                                  txtctrl: ctrl.amountctrl,
                                  txttype: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () =>
                                      ctrl.onwhichone(chooseone: ctrl.Reason),
                                  Label: 'Reason',
                                  txtctrl: ctrl.reasonctrl,
                                  txttype: TextInputType.name,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () {
                                    ctrl.onwhichone(chooseone: ctrl.Reaciver);
                                  },
                                  Label: 'The Reciver',
                                  txtctrl: ctrl.towhoctrl,
                                  txttype: TextInputType.name,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () =>
                                      ctrl.onwhichone(chooseone: ctrl.payment),
                                  Label: 'PaymentWay',
                                  txtctrl: ctrl.paymentwayctrl,
                                  txttype: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () {
                                    ctrl.onwhichone(chooseone: ctrl.Date);
                                  },
                                  Label: 'Date',
                                  txtctrl: ctrl.datectrl,
                                  txttype: TextInputType.datetime,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Txtf(
                                  inputcolor: xblue,
                                  textcolor: Colors.black,
                                  ontap: () {
                                    ctrl.onwhichone(chooseone: ctrl.NOTE);
                                  },
                                  Label: 'Note',
                                  txtctrl: ctrl.notectrl,
                                  txttype: TextInputType.name,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      ElevatedButton(
                        onPressed: () {
                          ctrl.sendDespesas();
                        },
                        child: Container(
                          width: xwidth(context),
                          child: Center(child: Text('Confrim')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Obx(
                  () => Container(
                    width: xwidth(context),
                    color: xblue,
                    child: ctrl.whichone.value == ctrl.payment
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ctrl.onpayment('Pix');
                                    },
                                    child: Container(
                                      width: xwidth(context),
                                      child: Center(child: Text('PIX')),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ctrl.onpayment('CASH');
                                    },
                                    child: Container(
                                      width: xwidth(context),
                                      child: Center(child: Text('CASH')),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ctrl.onpayment('CARD');
                                    },
                                    child: Container(
                                      width: xwidth(context),
                                      child: Center(child: Text('CARD')),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : ctrl.whichone.value == ctrl.Reason
                        ? ListView.builder(
                            itemCount: ctrl.Reasonlist.length,

                            itemBuilder: (context, i) {
                              final x = ctrl.Reasonlist[i];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton(
                                  onPressed: () {
                                    ctrl.reasonctrl.text = x;
                                    // Get.reload();
                                  },
                                  child: Container(
                                    width: xwidth(context),
                                    child: Center(child: Text(x)),
                                  ),
                                ),
                              );
                            },
                          )
                        : ctrl.whichone.value == ctrl.Reaciver
                        ? ListView.builder(
                            itemCount: ctrl.forlist.length,

                            itemBuilder: (context, i) {
                              final x = ctrl.forlist[i];
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton(
                                  onPressed: () {
                                    ctrl.towhoctrl.text = x;
                                    // Get.reload();
                                  },
                                  child: Container(
                                    width: xwidth(context),
                                    child: Center(child: Text(x)),
                                  ),
                                ),
                              );
                            },
                          )
                        : ctrl.whichone.value == ctrl.Date
                        ? Column(
                            children: [
                              Expanded(
                                child: Container(
                                  width: xwidth(context),
                                  child: Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: ColorScheme.light(
                                        onPrimary: xyellow,
                                        secondary: Colors.white,
                                        onSurface: xteal,
                                      ),
                                    ),
                                    child: CalendarDatePicker(
                                      initialDate: DateTime.now(),
                                      onDateChanged: (value) {
                                        final DateFormat dtf = DateFormat(
                                          'dd/MM/yyyy',
                                        );

                                        ctrl.datectrl.text = dtf
                                            .format(value)
                                            .toString();
                                      },

                                      firstDate: DateTime(2025),
                                      lastDate: DateTime(2030),
                                    ),
                                  ),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  final dtf = DateFormat('dd/MM/yyyy');
                                  ctrl.datectrl.text = dtf
                                      .format(DateTime.now())
                                      .toString();
                                },
                                child: Container(
                                  width: xwidth(context),
                                  child: Center(child: Text('today')),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(),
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

class Txtf extends StatelessWidget {
  final String? hint;
  final void Function() ontap;
  final String Label;
  final TextEditingController txtctrl;
  final TextInputType txttype;
  final Color textcolor;
  final Color inputcolor;
  final Function(String)? onchange;
  Txtf({
    this.hint,
    required this.inputcolor,
    required this.Label,
    required this.txtctrl,
    required this.txttype,
    required this.ontap,
    required this.textcolor,
    this.onchange,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextField(
      keyboardType: txttype,
      onTap: ontap,
      onChanged: onchange,

      style: TextStyle(color: inputcolor, fontWeight: FontWeight.w900),
      controller: txtctrl,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
        label: Text(Label, style: TextStyle(color: textcolor)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
