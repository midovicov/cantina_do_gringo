import 'package:cloud_firestore/cloud_firestore.dart';

class Despesasmodel {
  final String docid;
  final double amount;
  final String reason;
  final String towho;
  final String paymentway;
  final String note;
  final DateTime date;
  Despesasmodel({
    required this.docid,
    required this.amount,
    required this.reason,
    required this.towho,
    required this.paymentway,
    required this.note,
    required this.date,
  });
  Map<String, dynamic> tomap() {
    return {
      'DESPESAS_DATE': date,
      'DESPESAS_AMOUT': amount,
      'DESPESAS_REASON': reason,
      'DESPESAS_TOWHO': towho,
      'DESPESAS_PAYMENTWAY': paymentway,
      'DESPESAS_NOTE': note,
    };
  }

  factory Despesasmodel.fromMap(Map<String, dynamic> data, String docid) {
    return Despesasmodel(
      amount: (data['DESPESAS_AMOUT'] as num).toDouble(),
      reason: data['DESPESAS_REASON'],
      towho: data['DESPESAS_TOWHO'],
      paymentway: data['DESPESAS_PAYMENTWAY'],
      note: data['DESPESAS_NOTE'],
      date: (data['DESPESAS_DATE'] as Timestamp).toDate(),
      docid: docid,
    );
  }
}
