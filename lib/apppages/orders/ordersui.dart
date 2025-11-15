import 'package:cantina_do_gringo/statics/design.dart';
import 'package:cantina_do_gringo/tests/dropdown.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'ordersctrl.dart'; // استدعاء الكنترولر

class Orderui extends StatelessWidget {
  final controller = Get.find<Ordersctrl>();

  void openDropdown(BuildContext context) {
    showDialog(
      context: context,
      useSafeArea: true,
      builder: (_) => Dialog(
        child: Container(
          width: xwidth(context) > xheight(context)
              ? xwidth(context) / 3
              : xwidth(context),
          height: xheight(context) / 3,
          padding: REdgeInsets.all(4),
          child: Obx(
            () => ListView.builder(
              itemCount: controller.products.length,

              itemBuilder: (context, index) {
                final lista = controller.products;
                final x = controller.products[index];
                final y = controller.thecount[index].value;
                return lista.isEmpty
                    ? Center(child: Obx(() => Text('there are no item')))
                    : Obx(
                        () => InkWell(
                          onTap:
                              controller.thecount[index].value == 0 ||
                                  x.productAmount == 0
                              ? null
                              : () {
                                  controller.additem(
                                    lucros: x.productLucro,
                                    name: x.productName,
                                    price: x.productPrice,
                                    und: controller.thecount[index].value,
                                    productid: x.id,
                                  );
                                },

                          child: Card(
                            margin: REdgeInsets.symmetric(vertical: 6),
                            child: Padding(
                              padding: REdgeInsets.all(4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      " ${x.productName}",
                                      style: TextStyle(
                                        fontSize:
                                            xwidth(context) < xheight(context)
                                            ? 8.sp
                                            : 6.sp,
                                        color: x.productAmount == 0
                                            ? xcolor
                                            : Colors.black,
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    flex: 2,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.remove),
                                          onPressed: () =>
                                              controller.decrement(index),
                                        ),
                                        Obx(
                                          () => Text(
                                            controller.thecount[index]
                                                .toString(),
                                            style: TextStyle(
                                              fontSize:
                                                  xwidth(context) <
                                                      xheight(context)
                                                  ? 8.sp
                                                  : 6.sp,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: Icon(Icons.add),
                                          onPressed: () =>
                                              controller.increment(index),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: xwidth(context),
          height: xheight(context),
          color: xcolor,
          child: xwidth(context) > xheight(context)
              ? Row(
                  children: [
                    //-------------------------- fatura
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: EdgeInsets.all(20),
                        width: xwidth(context),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Obx(
                                  () => IconButton(
                                    onPressed: controller.orderitems.isEmpty
                                        ? null
                                        : () {
                                            controller.orderitems.clear();
                                            controller.totalprices.value = 0.0;
                                          },
                                    icon: Icon(Icons.cancel_rounded),
                                  ),
                                ),
                                Text('conta Num  '),
                                Expanded(
                                  child: Text(
                                    '${DateTime.now().microsecondsSinceEpoch.toString()}',
                                    style: TextStyle(color: xcolor),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Expanded(child: Container(child: Text('item'))),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Container(child: Text('un')),
                                      ),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: Container(child: Text('price')),
                                      ),
                                      SizedBox(width: 20),
                                      Expanded(
                                        child: Container(child: Text('Total')),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Obx(
                                () => ListView.builder(
                                  itemCount: controller.orderitems.length,
                                  itemBuilder: (context, i) {
                                    final c = controller.orderitems[i];

                                    return InkWell(
                                      onLongPress: () {
                                        controller.Removeitem(i);
                                      },
                                      child: Card(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Expanded(child: Text(c['name'])),
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      child: Text(
                                                        c['und'].toString(),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 20),
                                                  Expanded(
                                                    child: Container(
                                                      child: Text(
                                                        'R\$ ${c['price'].toString()}',
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 20),
                                                  Expanded(
                                                    child: Container(
                                                      child: Text(
                                                        'R\$ ${c['totalprice'].toString()}',
                                                      ),
                                                    ),
                                                  ),
                                                ],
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
                            Divider(),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(child: Text('TOTAL PRICES')),
                                ),
                                Obx(
                                  () => Container(
                                    child: Text(
                                      "R\$ ${controller.totalprices.value.toString()}",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Obx(
                              () => Row(
                                children: [
                                  IconButton(
                                    onPressed: controller.orderitems.isEmpty
                                        ? null
                                        : () =>
                                              controller.confirmodrer(context),

                                    icon: Icon(Icons.send_rounded),
                                  ),
                                  SizedBox(width: 5),
                                  IconButton(
                                    onPressed: controller.orderitems.isEmpty
                                        ? null
                                        : controller.contapdf,

                                    icon: Icon(Icons.picture_as_pdf),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    //-----------------------------categories
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xpurple,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'bolo';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/bolo.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xblue,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'salgados';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/coxinha.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xteal,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'doces';
                                  controller.bringdata(catname);

                                  openDropdown(context);
                                  print(
                                    'this is the the acount length = ,,,"${controller.thecount.length}",,,',
                                  );
                                },
                                icon: Image.asset('assets/images/pudim.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              color: xyellow,
                              width: xwidth(context),
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'combo';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/combo.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'bebidas';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/bebidas.png'),
                              ),
                              color: twitter,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'sorvete';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/ice.png'),
                              ),
                              color: xteal,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'snacks';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/snacks.png'),
                              ),
                              color: xpurple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Scaffold(
                  drawer: Drawer(
                    child: Container(
                      height: xheight(context),
                      width: xwidth(context) / 4,
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xpurple,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'bolo';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/bolo.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xblue,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'salgados';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/coxinha.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              color: xteal,
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'doces';
                                  controller.bringdata(catname);

                                  openDropdown(context);
                                  print(
                                    'this is the the acount length = ,,,"${controller.thecount.length}",,,',
                                  );
                                },
                                icon: Image.asset('assets/images/pudim.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              color: xyellow,
                              width: xwidth(context),
                              child: IconButton(
                                onPressed: () {
                                  String catname = 'combo';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/combo.png'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'bebidas';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/bebidas.png'),
                              ),
                              color: twitter,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'sorvete';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/ice.png'),
                              ),
                              color: xteal,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              width: xwidth(context),
                              child: IconButton(
                                iconSize: 48,
                                onPressed: () {
                                  String catname = 'snacks';
                                  controller.bringdata(catname);
                                  openDropdown(context);
                                },
                                icon: Image.asset('assets/images/snacks.png'),
                              ),
                              color: xpurple,
                            ),
                          ),
                        ],
                      ),
                    ),
                    width: xwidth(context) / 4,
                  ),

                  body: Container(
                    padding: REdgeInsets.all(4),
                    width: xwidth(context),
                    color: Colors.white,
                    child: Column(
                      children: [
                        Builder(
                          builder: (context) => ElevatedButton(
                            onPressed: Scaffold.of(context).openDrawer,
                            child: Container(
                              width: xwidth(context),
                              child: Center(child: Text(' The Categories')),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Obx(
                              () => IconButton(
                                onPressed: controller.orderitems.isEmpty
                                    ? null
                                    : () {
                                        controller.orderitems.clear();
                                        controller.totalprices.value = 0.0;
                                      },
                                icon: Icon(Icons.cancel_rounded),
                              ),
                            ),
                            Text('conta Num  '),
                            Expanded(
                              child: Text(
                                '${DateTime.now().microsecondsSinceEpoch.toString()}',
                                style: TextStyle(color: xcolor),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Expanded(child: Container(child: Text('item'))),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(child: Container(child: Text('un'))),
                                  SizedBox(width: 20),
                                  Expanded(
                                    child: Container(child: Text('price')),
                                  ),
                                  SizedBox(width: 4.w),
                                  Expanded(
                                    child: Container(child: Text('Total')),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Obx(
                            () => ListView.builder(
                              itemCount: controller.orderitems.length,
                              itemBuilder: (context, i) {
                                final c = controller.orderitems[i];

                                return InkWell(
                                  onLongPress: () {
                                    controller.Removeitem(i);
                                  },
                                  child: Card(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Expanded(child: Text(c['name'])),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  child: Text(
                                                    c['und'].toString(),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 5.w),
                                              Expanded(
                                                child: Container(
                                                  child: Text(
                                                    'R\$ ${c['price'].toString()}',
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 5.w),
                                              Expanded(
                                                child: Container(
                                                  child: Text(
                                                    'R\$ ${c['totalprice'].toString()}',
                                                  ),
                                                ),
                                              ),
                                            ],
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
                        Divider(),
                        Row(
                          children: [
                            Expanded(
                              child: Container(child: Text('TOTAL PRICES')),
                            ),
                            Obx(
                              () => Container(
                                child: Text(
                                  "R\$ ${controller.totalprices.value.toString()}",
                                ),
                              ),
                            ),
                          ],
                        ),
                        Obx(
                          () => Row(
                            children: [
                              IconButton(
                                onPressed: controller.orderitems.isEmpty
                                    ? null
                                    : () => controller.confirmodrer(context),

                                icon: Icon(Icons.send_rounded),
                              ),
                              SizedBox(width: 5),
                              IconButton(
                                onPressed: controller.orderitems.isEmpty
                                    ? null
                                    : controller.contapdf,

                                icon: Icon(Icons.picture_as_pdf),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
