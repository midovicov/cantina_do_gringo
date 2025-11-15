import 'package:cantina_do_gringo/models/despesasmodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:intl/intl.dart';

class Adddespesasctrl extends GetxController {
  TextEditingController amountctrl = TextEditingController();
  TextEditingController reasonctrl = TextEditingController();
  TextEditingController towhoctrl = TextEditingController();
  TextEditingController paymentwayctrl = TextEditingController();
  TextEditingController notectrl = TextEditingController();
  TextEditingController datectrl = TextEditingController();

  void onpayment(String thepayment) {
    paymentwayctrl.text = thepayment;
    refresh();
  }

  void ontowho(String toho) {
    towhoctrl.text = toho;
    refresh();
  }

  void onreason(String reson) {
    reasonctrl.text = reson;
    refresh();
  }

  RxString whichone = ''.obs;
  void onwhichone({required String chooseone}) {
    whichone.value = chooseone;
  }

  String payment = 'Payment';
  String Amount = 'amount';
  String Reason = 'reason';
  String Reaciver = 'reaciver';
  String NOTE = 'note';
  String Date = 'Date';
  List forlist = [
    'ELETRICIDADE',
    'MEI',
    'ONLINESHOP',
    'COCALCOLA',
    'CAPSULS',
    'PRODUCTS',
    'BOMBANEIARY',
    'Mohamed',
    'paula',
    'CreditCard',
  ];
  List Reasonlist = ['Fatura', 'compras', 'loan'];

  Future sendDespesas() async {
    final theamount = double.tryParse(amountctrl.text);
    final dateformat = DateFormat('dd/MM/yyyy');
    final prase = dateformat.parse(datectrl.text);

    final despesas = Despesasmodel(
      docid: "",
      amount: theamount ?? 0.0,
      reason: reasonctrl.text,
      towho: towhoctrl.text,
      paymentway: paymentwayctrl.text,
      note: notectrl.text,
      date: prase,
    );
    try {
      await FirebaseFirestore.instance
          .collection('TheExpenses')
          .doc()
          .set(despesas.tomap());
      Get.snackbar('SUCCESS', 'THE ITEM HAD BEEN ADDED');
      amountctrl.clear();
      notectrl.clear();
      towhoctrl.clear();
      reasonctrl.clear();
      datectrl.clear();
      paymentwayctrl.clear();
    } catch (e) {
      Get.snackbar('OH NO!', 'WE HAVE PROBLEM TO ADD THE ITEM ');
    }
  }
}
