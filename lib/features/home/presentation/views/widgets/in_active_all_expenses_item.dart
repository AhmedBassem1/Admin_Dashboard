import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../model/all_expenses_item_model.dart';
import 'all_expenses_item_header.dart';

class InActiveAllExpensesItem extends StatelessWidget {
  const InActiveAllExpensesItem({
    super.key,
    required this.allExpensesItemModel,
  });

  final AllExpensesItemModel allExpensesItemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
              side: BorderSide(width: 1,color: Color(0xffF1F1F1)),
              borderRadius: BorderRadius.circular(12)
          )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensesItemHeader(image:allExpensesItemModel.image ,),
          SizedBox(height: 32,),
          Text(allExpensesItemModel.title,style: AppStyles.styleSemiBold16(context).copyWith(color: Color(0xff064061)),),
          SizedBox(height: 8,),
          Text(allExpensesItemModel.date,style: AppStyles.styleRegular14(context).copyWith(color: Color(0xffAAAAAA)),),
          SizedBox(height: 16,),
          Text(allExpensesItemModel.price,style: AppStyles.styleSemiBold24(context).copyWith(color: Color(0xff4EB7F2)),),

        ],
      ),
    );
  }
}