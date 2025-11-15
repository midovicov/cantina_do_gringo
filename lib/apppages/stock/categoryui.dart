import 'package:cantina_do_gringo/apppages/stock/categoryctrl.dart';
import 'package:cantina_do_gringo/models/prodouctsmodel.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Categoryui extends StatelessWidget {
  final Categoryctrl ctrl = Get.put(Categoryctrl());

  void opennewproduct(BuildContext context) {
    showDialog(
      useSafeArea: true,
      context: context,
      builder: (_) {
        return Dialog(
          child: ctrl.catname.value.isNotEmpty
              ? Container(
                  height: xheight(context) / 3,
                  width: xwidth(context),
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            // productname
                            Expanded(
                              child: TextField(
                                controller: ctrl.pronamectrl,
                                keyboardType: TextInputType.name,
                                decoration: InputDecoration(
                                  label: Text(
                                    'ProductName',
                                    style: TextStyle(
                                      fontSize:
                                          xwidth(context) < xheight(context)
                                          ? 10
                                          : 16,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                onChanged: (value) => ctrl.mylucros(),
                                controller: ctrl.proprictrl,
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: InputDecoration(
                                  label: Text(
                                    'price',
                                    style: TextStyle(
                                      fontSize:
                                          xwidth(context) < xheight(context)
                                          ? 10
                                          : 16,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            // amount
                            Expanded(
                              child: TextField(
                                controller: ctrl.proamoctrl,
                                keyboardType: TextInputType.numberWithOptions(),
                                decoration: InputDecoration(
                                  label: Text(
                                    'Amount',
                                    style: TextStyle(
                                      fontSize:
                                          xwidth(context) < xheight(context)
                                          ? 10
                                          : 16,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                onChanged: (value) => ctrl.mylucros(),
                                controller: ctrl.procosctrl,
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: InputDecoration(
                                  label: Text(
                                    'cost',
                                    style: TextStyle(
                                      fontSize:
                                          xwidth(context) < xheight(context)
                                          ? 10
                                          : 16,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: ctrl.prolucctrl,
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: InputDecoration(
                                  label: Text(
                                    'lucro',
                                    style: TextStyle(
                                      fontSize:
                                          xwidth(context) < xheight(context)
                                          ? 10
                                          : 16,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ctrl.isedit.value == true
                                ? IconButton(
                                    onPressed: () {
                                      ctrl.editproduct();
                                    },
                                    icon: Icon(Icons.edit),
                                  )
                                : IconButton(
                                    onPressed: () {
                                      ctrl.confirmadd();
                                    },
                                    icon: Icon(Icons.add_rounded),
                                  ),
                          ),
                          Expanded(
                            child: IconButton(
                              onPressed: () {
                                ctrl.canceladd(context);
                              },
                              icon: Icon(Icons.cancel_rounded),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              : Container(
                  child: Center(child: Text('choose the category first')),
                ),
        );
      },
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
          child: xheight(context) > xwidth(context)
              ? Column(
                  children: [
                    // categories button
                    Expanded(
                      flex: 1,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        children: [
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('bolo');
                              },
                              icon: Image.asset(
                                'assets/images/bolo.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('doces');
                              },
                              icon: Image.asset(
                                'assets/images/pudim.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('salgados');
                              },
                              icon: Image.asset(
                                'assets/images/coxinha.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('combo');
                              },
                              icon: Image.asset(
                                'assets/images/combo.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('bebidas');
                              },
                              icon: Image.asset(
                                'assets/images/bebidas.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('sorvete');
                              },
                              icon: Image.asset(
                                'assets/images/ice.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          //-----------------------
                          Container(
                            width: xwidth(context) / 3,
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('snacks');
                              },
                              icon: Image.asset(
                                'assets/images/snacks.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 10,
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Container(
                                width: xwidth(context),
                                height: xheight(context),
                                color: Colors.white,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                'The Product Name',
                                                style: TextStyle(
                                                  fontSize:
                                                      xwidth(context) <
                                                          xheight(context)
                                                      ? 10
                                                      : 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                'QAUNITY',
                                                style: TextStyle(
                                                  fontSize:
                                                      xwidth(context) <
                                                          xheight(context)
                                                      ? 10
                                                      : 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                'The Price',
                                                style: TextStyle(
                                                  fontSize:
                                                      xwidth(context) <
                                                          xheight(context)
                                                      ? 10
                                                      : 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                'The Cost',
                                                style: TextStyle(
                                                  fontSize:
                                                      xwidth(context) <
                                                          xheight(context)
                                                      ? 10
                                                      : 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text(
                                                'The Lucros',
                                                style: TextStyle(
                                                  fontSize:
                                                      xwidth(context) <
                                                          xheight(context)
                                                      ? 10
                                                      : 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Obx(() {
                                      if (ctrl.catname.value.isEmpty) {
                                        return Center(
                                          child: Text(
                                            'choose the category',
                                            style: TextStyle(
                                              fontSize:
                                                  xwidth(context) <
                                                      xheight(context)
                                                  ? 10
                                                  : 16,
                                            ),
                                          ),
                                        );
                                      }

                                      if (ctrl.products.isEmpty) {
                                        return Center(
                                          child: Text(
                                            'THERE ARE NO PRODUCTS AT ${ctrl.catname.value.toUpperCase()} CATEGORY YET',
                                          ),
                                        );
                                      }

                                      return Expanded(
                                        child: ListView.builder(
                                          itemCount: ctrl.products.length,
                                          itemBuilder: (context, index) {
                                            final x = ctrl.products[index];
                                            return InkWell(
                                              onTap: () {},
                                              onLongPress: () {
                                                ctrl.deleteProduct(x);
                                              },
                                              child: Card(
                                                child: Obx(
                                                  () => Row(
                                                    children: [
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productName,
                                                            style: TextStyle(
                                                              fontSize:
                                                                  xwidth(
                                                                        context,
                                                                      ) <
                                                                      xheight(
                                                                        context,
                                                                      )
                                                                  ? 10
                                                                  : 16,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productAmount
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  xwidth(
                                                                        context,
                                                                      ) <
                                                                      xheight(
                                                                        context,
                                                                      )
                                                                  ? 10
                                                                  : 16,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productPrice
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  xwidth(
                                                                        context,
                                                                      ) <
                                                                      xheight(
                                                                        context,
                                                                      )
                                                                  ? 10
                                                                  : 16,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productCost
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  xwidth(
                                                                        context,
                                                                      ) <
                                                                      xheight(
                                                                        context,
                                                                      )
                                                                  ? 10
                                                                  : 16,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productLucro
                                                                .toString(),
                                                            style: TextStyle(
                                                              fontSize:
                                                                  xwidth(
                                                                        context,
                                                                      ) <
                                                                      xheight(
                                                                        context,
                                                                      )
                                                                  ? 10
                                                                  : 16,
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                      ctrl.isedit.value == false
                                                          ? SizedBox()
                                                          : IconButton(
                                                              onPressed: () {
                                                                ctrl
                                                                    .productid
                                                                    .value = x
                                                                    .id;
                                                                opennewproduct(
                                                                  context,
                                                                );
                                                                ctrl.opentheedit(
                                                                  x,
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons.edit,
                                                              ),
                                                            ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Container(
                            color: xyellow,
                            height: xheight(context) / 8,
                            width: xwidth(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: xheight(context),
                                    color: xteal,
                                    child: MaterialButton(
                                      onPressed: () {
                                        opennewproduct(context);
                                      },
                                      child: Container(
                                        child: Obx(
                                          () => Row(
                                            children: [
                                              Text('ADD  '),
                                              Text(ctrl.catname.value),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Obx(
                                    () => Container(
                                      height: xheight(context),
                                      color: twitter,
                                      child: MaterialButton(
                                        onPressed: () {
                                          ctrl.isedit.value =
                                              !ctrl.isedit.value;
                                        },
                                        child: Container(
                                          child: ctrl.isedit.value == false
                                              ? Text('Edit')
                                              : Text('Cancel The Edit'),
                                        ),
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
                  ],
                )
              : Row(
                  children: [
                    // categories button
                    Expanded(
                      flex: 1,
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('bolo');
                              },
                              icon: Image.asset(
                                'assets/images/bolo.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('doces');
                              },
                              icon: Image.asset(
                                'assets/images/pudim.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('salgados');
                              },
                              icon: Image.asset(
                                'assets/images/coxinha.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('combo');
                              },
                              icon: Image.asset(
                                'assets/images/combo.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('bebidas');
                              },
                              icon: Image.asset(
                                'assets/images/bebidas.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('sorvete');
                              },
                              icon: Image.asset(
                                'assets/images/ice.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          //-----------------------
                          Container(
                            height: xheight(context) / 5,
                            color: xblue,
                            child: IconButton(
                              onPressed: () {
                                ctrl.bringdata('snacks');
                              },
                              icon: Image.asset(
                                'assets/images/snacks.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 14,
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: xwidth(context) / 20,
                                vertical: xheight(context) / 20,
                              ),
                              child: Container(
                                width: xwidth(context),
                                height: xheight(context),
                                color: Colors.white,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text('The Product Name'),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text('QAUNITY'),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text('The Price'),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text('The Cost'),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            child: Center(
                                              child: Text('The Lucros'),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Obx(() {
                                      if (ctrl.catname.value.isEmpty) {
                                        return Center(
                                          child: Text('choose the category'),
                                        );
                                      }

                                      if (ctrl.products.isEmpty) {
                                        return Center(
                                          child: Text(
                                            'THERE ARE NO PRODUCTS AT ${ctrl.catname.value.toUpperCase()} CATEGORY YET',
                                          ),
                                        );
                                      }

                                      return Expanded(
                                        child: ListView.builder(
                                          itemCount: ctrl.products.length,
                                          itemBuilder: (context, index) {
                                            final x = ctrl.products[index];
                                            return InkWell(
                                              onTap: () {},
                                              onLongPress: () {
                                                ctrl.deleteProduct(x);
                                              },
                                              child: Card(
                                                child: Obx(
                                                  () => Row(
                                                    children: [
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productName,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productAmount
                                                                .toString(),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productPrice
                                                                .toString(),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productCost
                                                                .toString(),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Center(
                                                          child: Text(
                                                            x.productLucro
                                                                .toString(),
                                                          ),
                                                        ),
                                                      ),
                                                      ctrl.isedit.value == false
                                                          ? SizedBox()
                                                          : IconButton(
                                                              onPressed: () {
                                                                ctrl
                                                                    .productid
                                                                    .value = x
                                                                    .id;
                                                                opennewproduct(
                                                                  context,
                                                                );
                                                                ctrl.opentheedit(
                                                                  x,
                                                                );
                                                              },
                                                              icon: Icon(
                                                                Icons.edit,
                                                              ),
                                                            ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Container(
                            color: xyellow,
                            height: xheight(context) / 8,
                            width: xwidth(context),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: xheight(context),
                                    color: xteal,
                                    child: MaterialButton(
                                      onPressed: () {
                                        opennewproduct(context);
                                      },
                                      child: Container(
                                        child: Obx(
                                          () => Row(
                                            children: [
                                              Text('ADD  '),
                                              Text(ctrl.catname.value),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Obx(
                                    () => Container(
                                      height: xheight(context),
                                      color: twitter,
                                      child: MaterialButton(
                                        onPressed: () {
                                          ctrl.isedit.value =
                                              !ctrl.isedit.value;
                                        },
                                        child: Container(
                                          child: ctrl.isedit.value == false
                                              ? Text('Edit')
                                              : Text('Cancel The Edit'),
                                        ),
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
                  ],
                ),
        ),
      ),
    );
  }
}
