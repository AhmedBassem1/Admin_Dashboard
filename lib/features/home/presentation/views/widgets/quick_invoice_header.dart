import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';

class QuickInvoiceHeader extends StatelessWidget {
  const QuickInvoiceHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text('Quick Invoice', style: AppStyles.styleSemiBold20(context).copyWith(color: Color(0xff064061)),),
      Spacer(),
      CircleAvatar(
        maxRadius: 24,
        minRadius: 24,
        backgroundColor:  Color(0xffFAFAFA),
        child: Icon(Icons.add_outlined, color: Color(0xff4EB7F2),),
      ),
    ],);
  }
}