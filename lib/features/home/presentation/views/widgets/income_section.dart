import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/custom_background.dart';
import 'Income_header.dart';
import 'income_section_body.dart';

class IncomeSection extends StatelessWidget {
  const IncomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(child:Column(
      children: [
        IncomeHeader(),
        SizedBox(height: 16,),
        IncomeSectionBody(),
      ],
    ) ,);
  }
}




