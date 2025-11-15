import 'package:cantina_do_gringo/apppages/reports/reports%20of%20despesas/showDespesasctrl.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Showdspesasreportui extends StatelessWidget {
  final Showdespesasctrl ctrl = Get.put(Showdespesasctrl());
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Obx(
        () => Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/out.png'),
              alignment: Alignment.bottomRight,
              opacity: 0.3,
              fit: BoxFit.contain,
            ),
            color: ctrl.thedespeas.value.isNotEmpty ? twitter : xcolor,
          ),
          width: xwidth(context),
          height: xheight(context),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () async {
                  final pick = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2027),
                    initialDateRange: DateTimeRange(
                      start: DateTime(2025, 9, 1),
                      end: DateTime(2025, 9, 30),
                    ),
                  );
                  if (pick != null) {
                    ctrl.setRange(pick);
                    ctrl.getDespesas();
                  }
                },
                child: Obx(
                  () => Row(
                    children: [
                      ctrl.thedespeas.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                ctrl.deletethedespesas();
                              },
                              icon: Icon(Icons.delete),
                            )
                          : SizedBox(),
                      Expanded(
                        child: Container(
                          width: xwidth(context),
                          child: Icon(Icons.calendar_month_rounded),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        child: Center(child: Text('THE AMOUNT')),
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        child: Center(child: Text('THE RECIVER')),
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        child: Center(child: Text('THE REASON')),
                        color: Colors.white,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        child: Center(child: Text('THE DATE')),
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    itemCount: ctrl.thedespeas.length,
                    itemBuilder: (context, i) {
                      final x = ctrl.thedespeas[i];
                      final date = DateFormat('dd/MM/yyyy');
                      final mydate = date.format(x.date);
                      return InkWell(
                        onLongPress: () {
                          Get.snackbar(
                            'delete the item?',
                            "do you want to delte this item",
                            icon: IconButton(
                              onPressed: () {
                                ctrl.deltedespense(x.docid);
                              },
                              icon: Icon(Icons.delete),
                            ),
                          );
                        },
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      "R\$ ${x.amount.toStringAsFixed(2)}",
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: Text(x.towho.toString()),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: Text(x.reason.toString()),
                                  ),
                                ),
                                Expanded(
                                  child: Center(child: Text(mydate.toString())),
                                ),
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
        ),
      ),
    );
  }
}
