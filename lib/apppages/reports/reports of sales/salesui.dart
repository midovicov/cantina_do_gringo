import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'salesctrl.dart';

class Salesui extends StatelessWidget {
  final Salesctrl ctrl = Get.put(Salesctrl());
  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Scaffold(
      body: Container(
        height: xheight(context),
        width: xwidth(context),
        child: Column(
          children: [
            Row(
              children: [
                Obx(
                  () => ElevatedButton(
                    onPressed: ctrl.Report.isNotEmpty
                        ? () {
                            ctrl.deltethesales();
                          }
                        : null,
                    child: ctrl.Report.isNotEmpty
                        ? Icon(Icons.cancel, color: xcolor)
                        : SizedBox(),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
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
                        ctrl.setRnage(pick);
                        ctrl.getreport();
                      }
                    },
                    child: Container(
                      width: xwidth(context),
                      child: Icon(Icons.date_range),
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Obx(
                () => Container(
                  decoration: BoxDecoration(
                    color: ctrl.Report.isEmpty ? xblue : xyellow,
                    image: DecorationImage(
                      image: AssetImage('assets/images/in.png'),
                      opacity: 0.5,
                      fit: BoxFit.contain,
                      alignment: Alignment.bottomRight,
                    ),
                  ),
                  width: xwidth(context),
                  height: xheight(context),

                  child: Column(
                    children: [
                      Expanded(
                        child: Obx(
                          () => ListView.builder(
                            itemCount: ctrl.Report.length,
                            itemBuilder: (context, int) {
                              final x = ctrl.Report[int];
                              return InkWell(
                                onTap: () => showorderdetail(context, int),
                                child: Card(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          child: Text('${x.orderid}'),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          child: Text(
                                            '${x.ordercreated.toIso8601String()}',
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          child: Text(
                                            'R\$ ${x.orderpice.toStringAsFixed(2)}',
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
                      ),
                      Container(
                        width: xwidth(context),
                        height: 50,
                        color: const Color.fromARGB(248, 0, 0, 0),
                        child: Obx(
                          () => Row(
                            children: [
                              Image.asset('assets/images/gringo.jpg'),
                              ctrl.Report.isEmpty
                                  ? SizedBox()
                                  : Expanded(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Text(
                                                  'Total saleS : ',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                Obx(
                                                  () => Text(
                                                    'R\$${ctrl.TOTALSALES.value}',
                                                    style: TextStyle(
                                                      color: xyellow,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 36,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          Expanded(
                                            child: Row(
                                              children: [
                                                Text(
                                                  'Total LUCROS : ',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                Obx(
                                                  () => Text(
                                                    'R\$ ${ctrl.TOTALLUCROS.value}',
                                                    style: TextStyle(
                                                      color: xyellow,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 36,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Text(
                                                  'Total Taxes : ',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                Obx(
                                                  () => Text(
                                                    'R\$ ${ctrl.TotalTaxa.value}',
                                                    style: TextStyle(
                                                      color: xyellow,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 36,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  //order details
  void showorderdetail(BuildContext context, int zndex) {
    showDialog(
      context: context,
      builder: (_) {
        final y = ctrl.Report[zndex];
        final x = y.orderitems;
        return Dialog(
          child: Container(
            padding: EdgeInsets.all(10),
            width: xwidth(context) / 2,
            height: xheight(context) / 2,
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: x.length,
                    itemBuilder: (context, i) {
                      final item = x[i];

                      return Card(
                        child: ListTile(
                          title: Text(item['name']),
                          subtitle: Row(
                            children: [
                              Text(
                                'ThePrice: R\$',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: xcolor,
                                ),
                              ),
                              Text(item['price'].toStringAsFixed(2)),
                              SizedBox(width: 3),
                              Text(
                                'QUANTITY: ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: xcolor,
                                ),
                              ),
                              Text(item['und'].toString()),
                              SizedBox(width: 3),
                              Text(
                                'Total: R\$',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: xcolor,
                                ),
                              ),
                              Text(item['totalprice'].toStringAsFixed(2)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  width: xwidth(context),
                  child: Text(
                    'TOTAL LUCROS OF THIS ORDER IS : R\$ ${y.orderlucros.toStringAsFixed(2)}',
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: (() {
                        ctrl.deleteorder(y.orderid);
                        Get.back();
                      }),
                      icon: Icon(Icons.cancel),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Get.back(),
                        child: Container(
                          width: xwidth(context),
                          child: Center(child: Text('close')),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
