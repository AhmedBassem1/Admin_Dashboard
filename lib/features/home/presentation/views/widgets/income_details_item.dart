import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../model/icome_details_model.dart';

class IncomeDetailsItem extends StatelessWidget {
  const IncomeDetailsItem({super.key, required this.incomeDetailsModel});
  final IncomeDetailsModel incomeDetailsModel;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        height:8 ,
        width: 8,
        decoration: ShapeDecoration(
            color: incomeDetailsModel.color ,
            shape: OvalBorder()),

      ),
      title: Text(incomeDetailsModel.title,style: AppStyles.styleRegular16(context).copyWith(color: Color(0xff064061)),),
      trailing: Text(incomeDetailsModel.present,style: AppStyles.styleMedium16(context).copyWith(color: Color(0xff208CC8)),),
    );
  }
}
