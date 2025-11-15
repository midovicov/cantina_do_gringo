import 'package:cantina_do_gringo/apppages/custos%20operacionais/operacionaisctrl.dart';
import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/addDespesasui.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:iconify_flutter_plus/icons/icons8.dart';
import 'package:intl/intl.dart';

class Opercionaisui extends StatelessWidget {
  Operacionaisctrl ctrl = Get.put(Operacionaisctrl());

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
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
                                ontap: () => null,
                                Label: 'The Product',
                                txtctrl: ctrl.productctrl,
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
                                onchange: (val) {
                                  ctrl.calculatevalor();
                                },
                                inputcolor: xblue,
                                textcolor: Colors.black,
                                ontap: () => null,
                                Label: 'The Price',
                                txtctrl: ctrl.pricectrl,
                                txttype: TextInputType.number,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Txtf(
                                onchange: (val) {
                                  ctrl.calculatevalor();
                                },

                                inputcolor: xblue,
                                textcolor: Colors.black,
                                ontap: () {
                                  null;
                                },
                                Label: 'The  Amount',
                                txtctrl: ctrl.amountctrl,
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
                                ontap: () => null,

                                Label: 'The Valor',
                                txtctrl: ctrl.valorctrl,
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
                                  showDialog(
                                    context: context,
                                    builder: (context) => date(
                                      onchangeddate: (val) {
                                        final DateFormat dtf = DateFormat(
                                          'dd/MM/yyyy',
                                        );
                                        ctrl.datectrl.text = dtf
                                            .format(val)
                                            .toString();
                                        Get.back();
                                      },
                                    ),
                                  );
                                },
                                Label: 'Date',
                                txtctrl: ctrl.datectrl,
                                txttype: TextInputType.datetime,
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
            Obx(
              () => ctrl.opexlist.isEmpty
                  ? SizedBox()
                  : Expanded(
                      child: Column(
                        children: [
                          Container(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: ctrl.filteropex.isNotEmpty
                                      ? () => ctrl.deletefilterlist()
                                      : () => ctrl.deleteopexlist(),
                                  icon: Icon(Icons.delete),
                                ),
                                ctrl.isfiltered.value
                                    ? Text(
                                        '${ctrl.filterdatestart.value}:${ctrl.filterdatend.value}',
                                      )
                                    : SizedBox(),

                                IconButton(
                                  onLongPress: () => ctrl.cancelfilter(),
                                  onPressed: () => showDialog(
                                    context: context,
                                    builder: (context) => date(
                                      onchangeddate: (val) {
                                        final DateFormat dtf = DateFormat(
                                          'dd/MM/yyyy',
                                        );
                                        ctrl.filterdatestart.value = dtf
                                            .format(val)
                                            .toString();
                                        Get.back(canPop: true);
                                        showDialog(
                                          context: context,
                                          builder: (context) => date(
                                            onchangeddate: (val) {
                                              final DateFormat dtf = DateFormat(
                                                'dd/MM/yyyy',
                                              );
                                              ctrl.filterdatend.value = dtf
                                                  .format(val)
                                                  .toString();
                                              ctrl.isfiltered.value = true;
                                              ctrl.filterdata();
                                              Get.back(canPop: true);
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  icon: Icon(Icons.calendar_today),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 5),
                          Container(
                            width: xwidth(context),
                            alignment: Alignment.center,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(child: Text('THE DATE')),
                                ),
                                Expanded(
                                  child: Container(child: Text("THE PRODUCT")),
                                ),
                                Expanded(
                                  child: Container(child: Text('THE AMOUNT')),
                                ),
                                Expanded(
                                  child: Container(child: Text('THE PRICE')),
                                ),
                                Expanded(
                                  child: Container(child: Text('THE VALOR')),
                                ),
                              ],
                            ),
                          ),

                          //----------------------------------------------------
                          Expanded(
                            child: ListView.builder(
                              itemCount: ctrl.filteropex.isNotEmpty
                                  ? ctrl.filteropex.length
                                  : ctrl.opexlist.length,

                              itemBuilder: (context, index) {
                                final isfiltered = ctrl.filteropex.isNotEmpty;
                                final opex = isfiltered
                                    ? ctrl.filteropex[index]
                                    : ctrl.opexlist[index];
                                final date = DateFormat(
                                  'dd/MM/yyyy',
                                ).format(opex.date);
                                return InkWell(
                                  onLongPress: () =>
                                      ctrl.deleteitem(opex.docid),

                                  child: Container(
                                    alignment: Alignment.center,
                                    width: xwidth(context),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            child: Text(date.toString()),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Text(opex.product),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Text(opex.amount.toString()),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Text(opex.price.toString()),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Text(opex.valor.toString()),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Container(
                            child: Row(
                              children: [
                                Text('The Total :'),
                                Text('${ctrl.totalvalor.value}'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class date extends StatelessWidget {
  Operacionaisctrl ctrl = Get.put(Operacionaisctrl());
  final Function(DateTime) onchangeddate;
  date({required this.onchangeddate});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Center(
      child: Container(
        width: xwidth(context),
        height: xheight(context) / 2,
        child: Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              onPrimary: twitter,
              secondary: Colors.black,
              onSurface: xpurple,
            ),
          ),
          child: Material(
            child: CalendarDatePicker(
              initialDate: DateTime.now(),
              firstDate: DateTime(2025),
              lastDate: DateTime(2030),
              onDateChanged: onchangeddate,
            ),
          ),
        ),
      ),
    );
  }
}
