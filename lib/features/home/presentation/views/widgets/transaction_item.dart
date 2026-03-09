import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../model/transaction_model.dart';

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key, required this.transactionModel});
  final TransactionModel transactionModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Color(0xffFAFAFA),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(transactionModel.title,style: AppStyles.styleSemiBold16(context).copyWith(color: Color(0xff064061)),),
        subtitle: Text(transactionModel.date,style: AppStyles.styleRegular16(context).copyWith(color: Color(0xffAAAAAA)),),
        trailing: Text(transactionModel.amount ,style: AppStyles.styleSemiBold16(context).copyWith(color: transactionModel.isWithdrawal ? Color(0xffF3735E) : Color(0xff7DD97B)),),
      ),
    );
  }
}
