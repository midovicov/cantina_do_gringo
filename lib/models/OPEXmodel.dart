import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

class Opexmodel {
  final String docid;
  final String product;
  final int amount;
  final double price;
  final double valor;
  final DateTime date;
  Opexmodel({
    required this.docid,
    required this.product,
    required this.amount,
    required this.price,
    required this.date,
    required this.valor,
  });
  Map<String, dynamic> tomap() {
    return {
      'prdouct': product,
      'amount': amount,
      'price': price,
      'valor': valor,
      'date': date,
    };
  }

  factory Opexmodel.fromMap(Map<String, dynamic> data, String docid) {
    return Opexmodel(
      docid: docid,
      product: data['prdouct'],
      amount: (data['amount'] as num).toInt(),
      price: (data['price'] as num).toDouble(),
      date: (data['date'] as Timestamp).toDate(),
      valor: (data['valor'] as num).toDouble(),
    );
  }
}
