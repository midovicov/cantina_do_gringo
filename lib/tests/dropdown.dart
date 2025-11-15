import 'package:cantina_do_gringo/apppages/orders/ordersctrl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class xDropdown extends StatelessWidget {
  late String xname;
  late int xcount;
  void xvoidplus;
  void xvoidmin;
  late int xindex;
  late var xmap;
  xDropdown({
    super.key,
    required xname,
    required xcount,
    required xvoidplus,
    required xvoidmin,
    required xindex,
    required xmap,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: xmap.map((x) {
          int index = xindex;
          return Card(
            margin: EdgeInsets.symmetric(vertical: 6),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(x[xname], style: TextStyle(fontSize: 16)),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () => xvoidmin,
                      ),
                      Text(
                        x[xcount].toString(),
                        style: TextStyle(fontSize: 16),
                      ),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: () => xvoidplus,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
