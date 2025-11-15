import 'package:cantina_do_gringo/models/OPEXmodel.dart';
import 'package:cantina_do_gringo/models/despesasmodel.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:intl/intl.dart';

class Operacionaisctrl extends GetxController {
  TextEditingController amountctrl = TextEditingController();
  TextEditingController pricectrl = TextEditingController();
  TextEditingController productctrl = TextEditingController();
  TextEditingController datectrl = TextEditingController();
  TextEditingController valorctrl = TextEditingController();
  RxString filterdatestart = ''.obs;
  RxString filterdatend = ''.obs;
  RxBool isfiltered = false.obs;

  @override
  var totalvalor = 0.0.obs;
  void onInit() {
    super.onInit();
    getdata();
    everAll([filteropex, opexlist], (_) {
      if (filteropex.isNotEmpty) {
        totalvalor.value = filteropex.fold(
          0.0,
          (sum, item) => sum + item.valor,
        );
      } else {
        totalvalor.value = opexlist.fold(0.0, (sum, item) => sum + item.valor);
      }
    });
  }

  RxDouble valor = 0.0.obs;
  Future sendDespesas() async {
    final theamount = int.tryParse(amountctrl.text);
    final price = double.tryParse(pricectrl.text);
    valor.value = theamount! * price!;

    final dateformat = DateFormat('dd/MM/yyyy');
    final prase = dateformat.parse(datectrl.text);

    final opex = Opexmodel(
      docid: "",
      amount: theamount ?? 0,
      date: prase,
      product: productctrl.text,
      price: price ?? 0.0,
      valor: valor.value,
    );
    try {
      await FirebaseFirestore.instance
          .collection('OPEX')
          .doc()
          .set(opex.tomap());
      Get.snackbar('SUCCESS', 'THE ITEM HAD BEEN ADDED');
      productctrl.clear();
      pricectrl.clear();
      amountctrl.clear();
      datectrl.clear();
    } catch (e) {
      Get.snackbar('OH NO!', 'WE HAVE PROBLEM TO ADD THE ITEM ');
    }
  }

  RxList<Opexmodel> opexlist = <Opexmodel>[].obs;
  void getdata() {
    FirebaseFirestore.instance
        .collection('OPEX')
        .orderBy('date', descending: false)
        .snapshots()
        .listen((snap) {
          final List<Opexmodel> list = snap.docs.map((doc) {
            return Opexmodel.fromMap(doc.data(), doc.id);
          }).toList();
          opexlist.value = list;
          totalvalor.value = opexlist.fold(
            0.0,
            (asum, item) => asum + item.valor,
          );
        });
  }

  RxList<Opexmodel> filteropex = <Opexmodel>[].obs;

  void filterdata() {
    final DateFormat format = DateFormat('dd/MM/yyyy');
    final DateTime? datestart = format.tryParse(filterdatestart.value);
    final DateTime? dateend = format.tryParse(filterdatend.value);
    FirebaseFirestore.instance
        .collection('OPEX')
        .where('date', isGreaterThanOrEqualTo: datestart)
        .where('date', isLessThanOrEqualTo: dateend)
        .snapshots()
        .listen((snap) {
          final List<Opexmodel> list = snap.docs.map((doc) {
            return Opexmodel.fromMap(doc.data(), doc.id);
          }).toList();
          filteropex.assignAll(list);
          totalvalor.value = filteropex.fold(
            0.0,
            (asum, item) => asum + item.valor,
          );
        });
  }

  void calculatevalor() {
    final amount = int.tryParse(amountctrl.text) ?? 0;
    final price = double.tryParse(pricectrl.text) ?? 0.0;
    if (amountctrl.text.isEmpty && pricectrl.text.isEmpty) {
      valorctrl.text = 'R\$ 0.00';
      refresh();
    } else {
      valor.value = price * amount;

      valorctrl.text = 'R\$ ${valor.value}';
      refresh();
    }
  }

  Future deleteitem(String docid) async {
    try {
      await FirebaseFirestore.instance.collection('OPEX').doc(docid).delete();
      opexlist.removeWhere((i) => i.docid == docid);
      filteropex.removeWhere((i) => i.docid == docid);
      Get.snackbar(
        'success',
        'the item had been deleted',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'ERROR',
        'the item had NOT been ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: twitter,
      );
    }
  }

  Future deletefilterlist() async {
    try {
      for (var i in filteropex) {
        await FirebaseFirestore.instance
            .collection('OPEX')
            .doc(i.docid)
            .delete();
      }
      Get.snackbar(
        'Sucesso',
        'A lista foi excluída',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'ERRO',
        'A lista não pode ser excluída',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: twitter,
      );
    }
  }

  Future deleteopexlist() async {
    try {
      for (var i in opexlist) {
        await FirebaseFirestore.instance
            .collection('OPEX')
            .doc(i.docid)
            .delete();
      }
      Get.snackbar(
        'sucess',
        'the List had been delted',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'EROOR',
        'the List had NOT been ',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: twitter,
      );
    }
  }

  void cancelfilter() {
    filteropex.clear();
    totalvalor.value = opexlist.fold(0.0, (aha, mha) => aha + mha.valor);
    isfiltered.value = !isfiltered.value;
  }
}
