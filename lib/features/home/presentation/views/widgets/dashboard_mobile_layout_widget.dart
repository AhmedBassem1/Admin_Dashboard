import 'package:flutter/material.dart';

import 'all_expenses.dart';
import 'income_section.dart';
import 'my_card_and_transaction_history_section.dart';
import 'quick_invoice.dart';

class DashboardMobileLayoutWidget extends StatelessWidget {
  const DashboardMobileLayoutWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 40,),
          AllExpenses(),
          SizedBox(height: 24,),
          QuickInvoice(),
          SizedBox(height: 24,),
          MyCardAndTransactionHistorySection(),
          SizedBox(height: 24,),
          IncomeSection()
        ],
      ),
    );
  }
}
