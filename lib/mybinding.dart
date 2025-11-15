import 'package:cantina_do_gringo/apppages/orders/ordersctrl.dart';
import 'package:cantina_do_gringo/mainpage/mainpagectrl.dart';
import 'package:get/get.dart';

class mybinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<Ordersctrl>(() => Ordersctrl());
    Get.lazyPut<MainpageCtrl>(() => MainpageCtrl());
  }
}
