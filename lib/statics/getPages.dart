import 'package:cantina_do_gringo/apppages/stock/categoryui.dart';
import 'package:cantina_do_gringo/apppages/orders/ordersui.dart';
import 'package:cantina_do_gringo/mainpage/mainpageui.dart';
import 'package:get/get.dart';

List<GetPage<dynamic>> appPages = [
  GetPage(name: '/Mainpage', page: () => Mainpage()),
  GetPage(name: '/Orderui', page: () => Orderui()),
  GetPage(name: '/catui', page: () => Categoryui()),
];
