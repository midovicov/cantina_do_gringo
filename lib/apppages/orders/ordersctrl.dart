import 'package:cantina_do_gringo/models/prodouctsmodel.dart';
import 'package:cantina_do_gringo/models/vendasmodel.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart'
    hide
        Container,
        Column,
        Text,
        Expanded,
        SizedBox,
        Alignment,
        TextStyle,
        MainAxisSize,
        CrossAxisAlignment,
        Center;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart'
    hide
        Container,
        Column,
        Row,
        Text,
        Expanded,
        SizedBox,
        Alignment,
        TextField,
        TextStyle,
        MainAxisSize,
        CrossAxisAlignment,
        Center;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Ordersctrl extends GetxController {
  var orderitems = <Map<String, dynamic>>[].obs;

  var dropdownfilter = <Map<String, dynamic>>[].obs;

  // زيادة العدد
  void increment(int index) {
    thecount[index].value++;
  }

  // نقص العدد
  void decrement(int index) {
    if (thecount[index].value > 0) {
      thecount[index].value--;
    }
  }

  // اضافة العناصر  للفاتورة
  void additem({
    required String name,
    required int und,
    required double price,
    required String productid,
    required double lucros,
  }) {
    double totalluc = und * lucros;
    double totalpr = und * price;
    orderitems.add({
      'name': name,
      'und': und,
      'price': price,
      'productid': productid,
      'totalprice': totalpr,
      'totallucros': totalluc,
    });
    the_totalprices();
    the_totallucros();
  }

  RxList<ProductModel> products = <ProductModel>[].obs;
  RxString catname = ''.obs;
  RxList<RxInt> thecount = <RxInt>[].obs;

  void bringdata(String Category) {
    catname.value = Category;
    catname.refresh();
    FirebaseFirestore.instance
        .collection("TheProducts")
        .where("productCategory", isEqualTo: catname.value)
        .snapshots()
        .listen((snapshot) {
          products.value = snapshot.docs.map((doc) {
            return ProductModel.fromMap(doc.data(), doc.id);
          }).toList();
          thecount.value = List.generate(products.length, (_) => 0.obs);
        });
  }

  // حذف عنصر  من الفاتورة
  void Removeitem(int index) {
    orderitems.removeAt(index);
    the_totalprices();
    the_totallucros();
  }

  // تجميع الارباح
  RxDouble totallucros = 0.0.obs;
  void the_totallucros() {
    totallucros.value = orderitems.fold(0.0, (sum, item) {
      return sum + (item['totallucros'] as double);
    });
  }

  // تجميع الاسعار الكلية
  RxDouble totalprices = 0.0.obs;
  void the_totalprices() {
    totalprices.value = orderitems.fold(0.0, (sum, item) {
      return sum + (item['totalprice'] as double);
    });
  }

  //send order to the database
  //بنعمل الوقت بالطريقة دي علشان نخليه يوم وشهر وسنة علشان يبقي اسهل في الداتا بيز
  Future sendorder() async {
    final time = DateTime.now();
    final dateonly = DateTime(time.year, time.month, time.day);

    final order = Vendasmodel(
      ordertax: taxa.value,
      orderpice: totalprices.value,
      orderpayment: payment.value,
      ordercreated: DateTime.now(),
      orderlucros: totallucros.value - taxa.value,
      orderid: DateTime.now().microsecondsSinceEpoch.toString(),
      orderdate: dateonly,
      orderitems: orderitems.toList(),
    );
    try {
      await FirebaseFirestore.instance
          .collection('TheSales')
          .doc(order.orderid)
          .set(order.tomap());
      Get.snackbar('sucess', 'the order had been added sucessfully');
    } catch (e) {
      Get.snackbar('error', 'we couldnt add the order');
    }
  }

  // تحويل الفاتورة الي pdf
  Future contapdf() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Container(
            child: pw.Column(
              children: [
                pw.Row(
                  children: [
                    pw.Text('conta Num  '),
                    pw.Expanded(
                      child: pw.Text(
                        '${DateTime.now().microsecondsSinceEpoch.toString()}',
                        // Remove style: TextStyle(color: xcolor), since it's not compatible with pdf package
                      ),
                    ),
                  ],
                ),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Expanded(child: pw.Container(child: pw.Text('item'))),
                    pw.Expanded(
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          pw.Expanded(
                            child: pw.Container(child: pw.Text('un')),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Expanded(
                            child: pw.Container(child: pw.Text('price')),
                          ),
                          pw.SizedBox(width: 20),
                          pw.Expanded(
                            child: pw.Container(child: pw.Text('Total')),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                ...orderitems
                    .map(
                      (c) => pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.center,
                        children: [
                          pw.Expanded(child: pw.Text(c['name'])),
                          pw.Expanded(
                            child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.end,
                              children: [
                                pw.Expanded(
                                  child: pw.Container(
                                    child: pw.Text(c['und'].toString()),
                                  ),
                                ),
                                pw.SizedBox(width: 20),
                                pw.Expanded(
                                  child: pw.Container(
                                    child: pw.Text(
                                      'R\$ ${c['price'].toString()}',
                                    ),
                                  ),
                                ),
                                pw.SizedBox(width: 20),
                                pw.Expanded(
                                  child: pw.Container(
                                    child: pw.Text(
                                      'R\$ ${c['totalprice'].toString()}',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
                pw.Divider(),
                pw.Row(
                  children: [
                    pw.Expanded(
                      child: pw.Container(child: pw.Text('TOTAL PRICES')),
                    ),
                    pw.Expanded(
                      child: pw.Container(
                        child: pw.Text('R\$ ${totalprices.value.toString()} '),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  // خصم كمية  البيع من كمية المبيعات
  Future updateQaunityofProducts() async {
    try {
      for (var i in orderitems) {
        String productid = i['productid'];
        int itemun = i['und'];
        DocumentSnapshot doc = await FirebaseFirestore.instance
            .collection('TheProducts')
            .doc(productid)
            .get();
        if (doc.exists) {
          int currentqutd = doc['productAmount'];
          int newqutd = currentqutd - itemun;
          await FirebaseFirestore.instance
              .collection('TheProducts')
              .doc(productid)
              .update({'productAmount': newqutd});
          Get.snackbar(
            'sucess',
            'the operation had been done',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      }
    } catch (e) {
      Get.snackbar(
        'problem',
        'we cant make the process of update the quanty of the product',
      );
    }
  }

  // تاكيد الدفع واضافة طريقة الدفع
  TextEditingController taxactrl = TextEditingController();
  RxDouble taxa = 0.0.obs;
  RxString payment = ''.obs;
  RxBool addtaxa = false.obs;
  confirmodrer(BuildContext context) {
    return showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          child: Container(
            height: xheight(context) / 2,
            width: xwidth(context) > xheight(context)
                ? xwidth(context) / 2
                : xwidth(context),
            // height: xheight(context) / 2,
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('confirm the payment'),
                  xwidth(context) > xheight(context)
                      ? Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onLongPress: () => addtaxa.value = true,
                                onPressed: () {
                                  payment.value = 'CASH';
                                  taxactrl.text = '0.00';
                                  taxa.value = double.tryParse(taxactrl.text)!;
                                },
                                child: Text('CASH'),
                              ),
                            ),
                            SizedBox(width: 5),

                            Expanded(
                              child: ElevatedButton(
                                onLongPress: () => addtaxa.value = true,
                                onPressed: () {
                                  payment.value = 'IFOOD';
                                  taxactrl.text = '0.00';
                                  taxa.value = double.tryParse(taxactrl.text)!;
                                },
                                child: Text('IFOOD'),
                              ),
                            ),
                            SizedBox(width: 5),

                            Expanded(
                              child: ElevatedButton(
                                onLongPress: () => addtaxa.value = true,
                                onPressed: () {
                                  payment.value = 'PIX';
                                  taxactrl.text = '0.00';
                                  taxa.value = double.tryParse(taxactrl.text)!;
                                },
                                child: Text('PIX'),
                              ),
                            ),
                            SizedBox(width: 5),

                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  payment.value = 'CARD';
                                  if (taxactrl.text.isEmpty ||
                                      taxactrl.text != "") {
                                    taxa.value = double.tryParse(
                                      taxactrl.text,
                                    )!;
                                  }
                                },
                                child: Text('CARD'),
                              ),
                            ),
                            SizedBox(width: 5),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    ElevatedButton(
                                      onLongPress: () => addtaxa.value = true,
                                      onPressed: () {
                                        payment.value = 'CASH';
                                        taxactrl.text = '0.00';
                                        taxa.value = double.tryParse(
                                          taxactrl.text,
                                        )!;
                                      },
                                      child: Container(
                                        width: xwidth(context),
                                        child: Center(child: Text('CASH')),
                                      ),
                                    ),
                                    SizedBox(height: 5),

                                    ElevatedButton(
                                      onLongPress: () => addtaxa.value = true,
                                      onPressed: () {
                                        payment.value = 'IFOOD';
                                        taxactrl.text = '0.00';
                                        taxa.value = double.tryParse(
                                          taxactrl.text,
                                        )!;
                                      },
                                      child: Container(
                                        width: xwidth(context),
                                        child: Center(child: Text('IFOOD')),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    ElevatedButton(
                                      onLongPress: () => addtaxa.value = true,
                                      onPressed: () {
                                        payment.value = 'PIX';
                                        taxactrl.text = '0.00';
                                        taxa.value = double.tryParse(
                                          taxactrl.text,
                                        )!;
                                      },
                                      child: Container(
                                        width: xwidth(context),
                                        child: Center(child: Text('PIX')),
                                      ),
                                    ),
                                    SizedBox(height: 5),

                                    ElevatedButton(
                                      onPressed: () {
                                        payment.value = 'CARD';
                                        if (taxactrl.text.isEmpty ||
                                            taxactrl.text != "") {
                                          taxa.value = double.tryParse(
                                            taxactrl.text,
                                          )!;
                                        }
                                      },
                                      child: Container(
                                        width: xwidth(context),
                                        child: Center(child: Text('CARD')),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                  SizedBox(height: 8),

                  TextField(
                    decoration: InputDecoration(
                      hint: payment.value.isEmpty || payment.value == ""
                          ? InkWell(child: Text('choose the payment '))
                          : InkWell(
                              onLongPress: () => addtaxa.value = true,
                              child: Text(payment.value),
                            ),

                      // labelText: 'payment',
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    enabled: addtaxa.value == true ? true : false,
                  ),

                  Obx(
                    () => TextField(
                      onChanged: (val) {
                        final tax = val.trim();
                        final prase = double.tryParse(tax);
                        taxa.value = prase!;
                      },
                      decoration: InputDecoration(
                        hintText: 'Enter the fees',

                        labelText: 'fees',
                      ),
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      controller: taxactrl,
                      enabled: payment.value == 'CARD' || addtaxa.value == true
                          ? true
                          : false,
                    ),
                  ),
                  Obx(
                    () => ElevatedButton(
                      onPressed: payment.value == ''
                          ? null
                          : () async {
                              sendorder();
                              updateQaunityofProducts();
                              orderitems.clear();
                              payment.value = '';
                              totalprices.value = 0.0;
                              Get.close(1);
                            },
                      child: Text('CONFIRM'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
