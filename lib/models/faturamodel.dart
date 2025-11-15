import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class Faturamodel {
  final String theID;
  final String thecompnay;
  final double amount;
  final DateTime vencimento;
  Faturamodel({
    required this.theID,
    required this.thecompnay,
    required this.amount,
    required this.vencimento,
  });
  Map<String, dynamic> tomap() {
    return {
      "Fatura_of": thecompnay,
      'Fatura_amount': amount,
      "Fatura_date": vencimento,
    };
  }

  factory Faturamodel.fromMap(Map<String, dynamic> data, docid) {
    return Faturamodel(
      theID: docid,
      thecompnay: data['Fatura_of'],
      amount: (data['Fatura_amount'] as num).toDouble(),
      vencimento: (data["Fatura_date"] as Timestamp).toDate(),
    );
  }
}
