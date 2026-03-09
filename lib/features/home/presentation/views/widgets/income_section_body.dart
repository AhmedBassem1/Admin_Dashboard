import 'package:flutter/material.dart';

import '../../../../../core/utils/size_config.dart';
import 'income_chart.dart';
import 'income_details.dart';

class IncomeSectionBody extends StatelessWidget {
  const IncomeSectionBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return width >=SizeConfig.desktop && width < 1750
        ? Column(
      children: [
        const IncomeChart(),
        const SizedBox(height: 12,),
        const IncomeDetails()
      ],
    )
        :  Row(
      children: [
        Expanded(child: IncomeChart()),
        Expanded(
            flex: 2,
            child: IncomeDetails()),
      ],
    );
  }
}
