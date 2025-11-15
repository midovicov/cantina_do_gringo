import 'package:cantina_do_gringo/apppages/orders/ordersui.dart';
import 'package:cantina_do_gringo/mainpage/mainpagectrl.dart';
import 'package:cantina_do_gringo/mainpage/mainpageui.dart';
import 'package:cantina_do_gringo/mainpage/startpage.dart';
import 'package:cantina_do_gringo/mybinding.dart';
import 'package:cantina_do_gringo/statics/apptheme.dart';
import 'package:cantina_do_gringo/test/animation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_file.dart';
import '../firebase_options.dart'; // بالنسبة لو main.dart في lib/

void main() async {
  Get.put(MainpageCtrl());
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Cantina do Gringo',
        theme: Apptheme.lightTheme,
        home: Mainpage(),
        getPages: [
          GetPage(
            name: '/orderui',
            page: () => Orderui(),
            binding: mybinding(),
          ),
          GetPage(name: '/main', page: () => Mainpage(), binding: mybinding()),
        ],
      ),
    );
  }
}
