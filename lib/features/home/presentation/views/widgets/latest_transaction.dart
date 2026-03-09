import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import 'latest_transaction_item_list.dart';

class LatestTransaction extends StatelessWidget {
  const LatestTransaction({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('LatestTransaction',style: AppStyles.styleMedium16(context).copyWith(color: Color(0xff064061)),),
        SizedBox(height: 12,),
        LatestTransactionItemList()
      ],
    );
  }
}
