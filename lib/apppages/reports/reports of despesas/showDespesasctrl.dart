import 'package:cantina_do_gringo/models/despesasmodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Showdespesasctrl extends GetxController {
  var thedespeas = <Despesasmodel>[].obs;
  var startdate = Rxn<DateTime>();
  var enddate = Rxn<DateTime>();
  void setRange(DateTimeRange range) {
    startdate.value = range.start;
    enddate.value = range.end;
  }

  Future getDespesas() async {
    if (startdate.value != null && enddate.value != null) {
      final doc = await FirebaseFirestore.instance
          .collection('TheExpenses')
          .where('DESPESAS_DATE', isGreaterThanOrEqualTo: startdate.value)
          .where('DESPESAS_DATE', isLessThanOrEqualTo: enddate.value)
          .get();
      thedespeas.value = doc.docs.map((e) {
        return Despesasmodel.fromMap(e.data(), e.id);
      }).toList();
    } else {
      return;
    }
  }

  Future<void> deletethedespesas() async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection("TheExpenses")
        .where('DESPESAS_DATE', isGreaterThanOrEqualTo: startdate.value)
        .where('DESPESAS_DATE', isLessThanOrEqualTo: enddate.value)
        .get();
    for (var i in querySnapshot.docs) {
      i.reference.delete();
    }
    thedespeas.clear();
  }

  Future<void> deltedespense(String id) async {
    await FirebaseFirestore.instance.collection("TheExpenses").doc(id).delete();
    thedespeas.removeWhere((e) => e.docid == id);
  }
}
