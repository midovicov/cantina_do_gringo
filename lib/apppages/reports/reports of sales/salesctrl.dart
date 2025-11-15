import 'package:cantina_do_gringo/models/vendasmodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Salesctrl extends GetxController {
  var startDate = Rxn<DateTime>();
  var endDate = Rxn<DateTime>();
  var Report = <Vendasmodel>[].obs;
  var items = <Map<String, dynamic>>[].obs;

  void setRnage(DateTimeRange range) {
    startDate.value = range.start;
    endDate.value = range.end;
  }

  Future getreport() async {
    if (startDate.value != null && endDate.value != null) {
      await FirebaseFirestore.instance
          .collection('TheSales')
          .where("order_created", isGreaterThanOrEqualTo: startDate.value)
          .where("order_created", isLessThanOrEqualTo: endDate.value)
          .snapshots()
          .listen((snapshot) {
            Report.value = snapshot.docs.map((doc) {
              return Vendasmodel.fromMap(doc.data(), doc.id);
            }).toList();
            final double TotalLucros = Report.fold(
              0.0,
              (sum, item) => sum + (item.orderlucros),
            );
            TOTALLUCROS.value = TotalLucros.toStringAsFixed(2);
            final double TotalVendas = Report.fold(
              0.0,
              (sum, item) => sum + (item.orderpice),
            );
            TOTALSALES.value = TotalVendas.toStringAsFixed(2);

            final double OrderTaxas = Report.fold(
              0.0,
              (sum, item) => sum + (item.ordertax),
            );
            TotalTaxa.value = OrderTaxas.toStringAsFixed(2);
          });
    } else {
      return;
    }
  }

  RxString TOTALLUCROS = ''.obs;
  RxString TOTALSALES = ''.obs;
  RxString TotalTaxa = ''.obs;

  RxString docid = ''.obs;
  getorderdetail(int index) {
    docid.value = Report[index].orderid;
  }

  Future<void> deltethesales() async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('TheSales')
        .where("order_created", isGreaterThanOrEqualTo: startDate.value)
        .where("order_created", isLessThanOrEqualTo: endDate.value)
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }

  Future<void> deleteorder(String id) async {
    try {
      await FirebaseFirestore.instance.collection('TheSales').doc(id).delete();
      Get.snackbar('Success', 'the Item had been deleted');
    } catch (e) {
      Get.snackbar('error', 'cant delete the item now');
    }
  }
}
