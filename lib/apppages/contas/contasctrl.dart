import 'package:cantina_do_gringo/models/faturamodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Contasctrl extends GetxController {
  TextEditingController companyctrl = TextEditingController();
  TextEditingController amountctrl = TextEditingController();
  TextEditingController datectrl = TextEditingController();
  RxList<Faturamodel> faturas = <Faturamodel>[].obs;
  Future<void> sendFatura() async {
    final valor = double.tryParse(amountctrl.text);
    final dateFormat = DateFormat('dd/MM/yyyy');
    final vencimento = datectrl.text;
    if (datectrl.text.length == 8) {
      final newvencimento =
          "${vencimento.substring(0, 2)}/${vencimento.substring(2, 4)}/${vencimento.substring(4, 8)}";
      datectrl.text = newvencimento;
    }
    try {
      final prase = dateFormat.parse(datectrl.text.trim());

      await FirebaseFirestore.instance
          .collection('TheBills')
          .doc()
          .set(
            Faturamodel(
              theID: '',
              thecompnay: companyctrl.text,
              amount: valor ?? 0.0,
              vencimento: prase,
            ).tomap(),
          );
    } catch (e) {
      Get.snackbar('error', 'we can´t add your bill now ');
    }
  }

  RxList<Faturamodel> thefaturas = <Faturamodel>[].obs;
  void bringcontas() {
    FirebaseFirestore.instance.collection("TheBills").snapshots().listen((x) {
      thefaturas.value = x.docs.map((y) {
        return Faturamodel.fromMap(y.data(), y.id);
      }).toList();
    });
  }

  RxString docid = ''.obs;
  Future<void> deletebill(String id) async {
    await FirebaseFirestore.instance.collection("TheBills").doc(id).delete();
  }
}
