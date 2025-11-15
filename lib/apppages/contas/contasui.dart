import 'package:cantina_do_gringo/apppages/contas/contasctrl.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasui.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Contasui extends StatelessWidget {
  Contasctrl ctrl = Get.put(Contasctrl());
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        width: xwidth(context),
        height: xheight(context),
        color: xblue,
        child: Column(
          children: [
            Container(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Txtf(
                            inputcolor: xyellow,

                            textcolor: twitter,

                            Label: 'THE COMPANY',
                            txtctrl: ctrl.companyctrl,
                            txttype: TextInputType.text,
                            ontap: () {},
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Txtf(
                            inputcolor: xyellow,

                            textcolor: twitter,

                            Label: 'THE AMOUNT',
                            txtctrl: ctrl.amountctrl,
                            txttype: TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            ontap: () {},
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Txtf(
                            inputcolor: xyellow,
                            textcolor: twitter,

                            hint: 'entre the date " 01102001"',
                            Label: 'THE DATE',
                            txtctrl: ctrl.datectrl,
                            txttype: TextInputType.datetime,
                            ontap: () {},
                          ),
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      ctrl.sendFatura();
                      ctrl.bringcontas();
                    },
                    child: Container(
                      width: xwidth(context),
                      child: Center(child: Text('confirm')),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(
                () => ctrl.thefaturas.isNotEmpty
                    ? Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  child: Text(
                                    "The Company",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  child: Text(
                                    "The Amount",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  child: Text(
                                    "The Date",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: ctrl.thefaturas.length,
                              itemBuilder: (contexr, i) {
                                final x = ctrl.thefaturas[i];
                                return InkWell(
                                  onLongPress: () => ctrl.deletebill(x.theID),
                                  child: Card(
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.all(8),
                                            child: Center(
                                              child: Text(
                                                x.thecompnay,
                                                style: TextStyle(color: xblue),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.all(8),
                                            child: Center(
                                              child: Text(
                                                x.amount.toString(),
                                                style: TextStyle(color: xblue),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.all(8),
                                            child: Center(
                                              child: Text(
                                                x.vencimento.toString(),
                                                style: TextStyle(color: xblue),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    : Center(
                        child: ElevatedButton(
                          onPressed: () {
                            ctrl.bringcontas();
                          },
                          child: Text('show the bills'),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
