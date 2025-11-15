import 'package:cantina_do_gringo/models/prodouctsmodel.dart';
import 'package:cantina_do_gringo/statics/design.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Categoryctrl extends GetxController {
  RxString catname = ''.obs;
  RxDouble lucros = 0.0.obs;
  TextEditingController pronamectrl = TextEditingController();
  TextEditingController proamoctrl = TextEditingController();
  TextEditingController proprictrl = TextEditingController();
  TextEditingController procosctrl = TextEditingController();
  TextEditingController prolucctrl = TextEditingController();
  //calculate the lucros
  void mylucros() {
    double price = double.tryParse(proprictrl.text) ?? 0.0;
    double cost = double.tryParse(procosctrl.text) ?? 0.0;
    lucros.value = price - cost;
    prolucctrl.text = lucros.value.toString();
  }

  //choose the category
  void chossecat(String cat) {
    catname.value = cat;
    catname.refresh();
  }

  //cancel add product
  void canceladd(BuildContext context) {
    proamoctrl.clear();
    pronamectrl.clear();
    procosctrl.clear();
    prolucctrl.clear();
    proprictrl.clear();
    navigator?.pop(context);
  }

  //send data to database
  Future<ProductModel?> confirmadd() async {
    final product = ProductModel(
      id: DateTime.now().microsecond.toString(),
      productCategory: catname.value,
      productName: pronamectrl.text.toString(),
      productAmount: int.tryParse(proamoctrl.text) ?? 0,
      productPrice: double.tryParse(proprictrl.text) ?? 0.0,
      productCost: double.tryParse(procosctrl.text) ?? 0.0,
      productLucro: double.tryParse(prolucctrl.text) ?? 0.0,
    );

    try {
      await FirebaseFirestore.instance
          .collection('TheProducts')
          .add(product.toMap())
          .then((_) {
            Get.snackbar(
              'sucess',
              'you added new product ',
              duration: Duration(seconds: 1),
              backgroundColor: xteal,
            );
          });
    } catch (e) {
      Get.snackbar(
        'error',
        'there are problem ',
        duration: Duration(seconds: 1),
        backgroundColor: xcolor,
      );
    }
    ;
  }

  //bring the data

  RxList<ProductModel> products = <ProductModel>[].obs;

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
        });
  }

  Future<void> deleteProduct(ProductModel product) async {
    try {
      await FirebaseFirestore.instance
          .collection("TheProducts")
          .doc(product.id) // 👈 الـ id اللي جه من Firestore
          .delete();
      Get.snackbar(
        "Success",
        "Product deleted successfully",
        duration: const Duration(seconds: 1),
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to delete product",
        duration: const Duration(seconds: 1),
      );
    }
  }

  RxString productid = ''.obs;
  Future<void> editproduct() async {
    final edit = ProductModel(
      id: productid.value,
      productCategory: catname.value,
      productName: pronamectrl.text.toString(),
      productAmount: int.tryParse(proamoctrl.text) ?? 0,
      productPrice: double.tryParse(proprictrl.text) ?? 0.0,
      productCost: double.tryParse(procosctrl.text) ?? 0.0,
      productLucro: double.tryParse(prolucctrl.text) ?? 0.0,
    );
    await FirebaseFirestore.instance
        .collection('TheProducts')
        .doc(productid.value)
        .set(edit.toMap());

    Get.snackbar('success', 'your edit had been done ');
  }

  void opentheedit(ProductModel p) {
    proamoctrl.text = p.productAmount.toString();
    pronamectrl.text = p.productName;
    procosctrl.text = p.productCost.toString();
    prolucctrl.text = p.productLucro.toString();
    proprictrl.text = p.productPrice.toString();
  }

  RxBool isedit = false.obs;
}
