import 'package:flutter/material.dart';

import '../../../model/transaction_model.dart';
import 'transaction_item.dart';

class TransactionItemList extends StatefulWidget {
  const TransactionItemList({super.key});

  @override
  State<TransactionItemList> createState() => _TransactionItemListState();
}
class _TransactionItemListState extends State<TransactionItemList> {

  List<TransactionModel> item = [
    TransactionModel(
        title: 'Cash Withdrawal',
        date: 'Landing Page project',
        amount: r'$20,129',
        isWithdrawal: true),
    TransactionModel(
        title: 'Cash Withdrawal',
        date: 'Landing Page project',
        amount: r'$20,129',
        isWithdrawal: false),
    TransactionModel(
        title: 'Cash Withdrawal',
        date: 'Landing Page project',
        amount: r'$20,129',
        isWithdrawal: false),
  ];
  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: item.map((e) => TransactionItem(transactionModel: e,)).toList(),);

  }
}
