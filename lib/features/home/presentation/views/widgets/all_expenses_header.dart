import 'package:flutter/material.dart';
import 'package:response_dashboard/core/utils/app_style.dart';

import 'custom_button_monthly.dart';

class AllExpensesHeader extends StatelessWidget {
  const AllExpensesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('All Expenses',style: AppStyles.styleSemiBold20(context).copyWith(color: Color(0xff064061)),),
        Expanded(child: SizedBox()),
        CustomButtonMonthly()
      ],
    );
  }
}

