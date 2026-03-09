import 'package:flutter/material.dart';

import 'custom_button.dart';

class QuickInvoiceButtonSection extends StatelessWidget {
  const QuickInvoiceButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomButton(title: 'Add more details',backgroundColor: Colors.white,titleBackgroundColor: Color(0xff4EB7F2),)),
        SizedBox(width: 24,),
        Expanded(child: CustomButton(title: 'Send Money',)),
      ],
    );
  }
}
