import 'package:cloud_firestore/cloud_firestore.dart';

class Vendasmodel {
  final double ordertax;
  final String orderpayment;
  final String orderid;
  final DateTime orderdate;
  final List<Map<String, dynamic>> orderitems;
  final double orderlucros;
  final DateTime ordercreated;
  final double orderpice;
  Vendasmodel({
    required this.ordertax,
    required this.orderpayment,
    required this.orderid,
    required this.orderdate,
    required this.orderitems,
    required this.orderlucros,
    required this.ordercreated,
    required this.orderpice,
  });
  Map<String, dynamic> tomap() {
    return {
      "order_tax": ordertax,
      "order_payment": orderpayment,
      "order_id": orderid,
      "order_date": orderdate,
      "order_item": orderitems,
      'order_lucros': orderlucros,
      'order_created': FieldValue.serverTimestamp(),
      'order_price': orderpice,
    };
  }

  factory Vendasmodel.fromMap(Map<String, dynamic> data, String orderid) {
    return Vendasmodel(
      ordertax: (data["order_tax"] as num).toDouble() ?? 0.0,
      orderpice: data["order_price"],
      orderpayment: data["order_payment"],
      orderid: orderid,
      orderdate: (data["order_date"] as Timestamp).toDate(),
      orderitems: List<Map<String, dynamic>>.from(data["order_item"]),
      orderlucros: (data["order_lucros"] as num).toDouble(),
      ordercreated: (data['order_created'] as Timestamp).toDate(),
    );
  }
}
