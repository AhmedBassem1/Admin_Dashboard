import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/custom_background.dart';

import 'latest_transaction.dart';
import 'quick_invoice_form.dart';
import 'quick_invoice_header.dart';

class QuickInvoice extends StatelessWidget {
  const QuickInvoice({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(child: 
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuickInvoiceHeader(),
        SizedBox(height: 24,),
        LatestTransaction(),
        Divider(
          height: 24*2,
          color: Color(0xffF1F1F1),
        ),
        QuickInvoiceForm(),

    ],
    ));
  }
}







