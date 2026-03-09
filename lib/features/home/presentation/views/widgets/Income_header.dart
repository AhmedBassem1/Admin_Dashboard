import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import 'custom_button_monthly.dart';

class IncomeHeader extends StatelessWidget {
  const IncomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Income',style: AppStyles.styleSemiBold20(context).copyWith(color: Color(0xff064061)),),
        Expanded(child: SizedBox()),
        CustomButtonMonthly()
      ],
    );
  }
}
