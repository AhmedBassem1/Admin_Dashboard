import 'package:flutter/material.dart';

import 'custom_background.dart';
import 'my_card_section.dart';
import 'transaction_history.dart';

class MyCardAndTransactionHistorySection extends StatelessWidget {
  const MyCardAndTransactionHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Column(children: [
        MyCardSection(),
        Divider(height: 20 * 2,color: Color(0xffF1F1F1),),
        TransactionHistory(),
      ],),);
  }
}
