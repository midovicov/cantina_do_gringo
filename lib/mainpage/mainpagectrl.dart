import 'dart:async';

import 'package:get/get.dart';

class MainpageCtrl extends GetxController {
  var Currenttime = ''.obs;
  Timer? timer;

  @override
  void onInit() {
    updatetime();
    timer = Timer.periodic(Duration(seconds: 1), (t) => updatetime());

    super.onInit();
  }

  void updatetime() {
    final date = DateTime.now();
    Currenttime.value =
        "${date.hour.toString().padLeft(2, "0")}:${date.minute.toString().padLeft(2, "0")}:${date.second.toString().padLeft(2, "0")} ";
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
