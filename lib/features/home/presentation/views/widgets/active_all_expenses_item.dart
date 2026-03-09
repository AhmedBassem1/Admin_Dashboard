import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../model/all_expenses_item_model.dart';
import 'all_expenses_item_header.dart';

class ActiveAllExpensesItem extends StatelessWidget {
  const ActiveAllExpensesItem({
    super.key,
    required this.allExpensesItemModel,
  });

  final AllExpensesItemModel allExpensesItemModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: ShapeDecoration(
          color: Color(0xff4EB7F2),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)
          )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AllExpensesItemHeader(image:allExpensesItemModel.image,
            imageBackground:Colors.white.withOpacity(0.10) ,
            imageColor: Colors.white ,
          ),
          SizedBox(height: 32,),
          Text(allExpensesItemModel.title,style: AppStyles.styleSemiBold16(context).copyWith(color: Color(0xffFFFFFF)),),
          SizedBox(height: 8,),
          Text(allExpensesItemModel.date,style: AppStyles.styleRegular14(context).copyWith(color: Color(0xffFAFAFA)),),
          SizedBox(height: 16,),
          Text(allExpensesItemModel.price,style: AppStyles.styleSemiBold24(context).copyWith(color: Color(0xffFFFFFF)),),

        ],
      ),
    );
  }
}
