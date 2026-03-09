import 'package:flutter/material.dart';
import 'package:response_dashboard/core/utils/app_style.dart';

import 'transaction_history_header.dart';
import 'transaction_item_list.dart';

class TransactionHistory extends StatelessWidget {
  const TransactionHistory({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TransactionHistoryHeader(),
        SizedBox(height: 20,),
        Text('13 April 2022',style: AppStyles.styleMedium16(context).copyWith(color: Color(0xffAAAAAA)),),
        SizedBox(height: 16,),
        TransactionItemList(),
      ],
    );
  }
}
