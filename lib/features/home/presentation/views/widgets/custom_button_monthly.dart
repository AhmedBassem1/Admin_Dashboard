import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';

class CustomButtonMonthly extends StatelessWidget {
  const CustomButtonMonthly({
    super.key,
  });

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
      child: Row(children: [
        Text('Monthly',style: AppStyles.styleMedium16(context).copyWith(color: Color(0xff064061)),),
        SizedBox(width: 18,),
        Transform.rotate(
            angle: -1.57079633 ,
            child: Icon( Icons.arrow_back_ios_new))
      ],),


    );
  }
}
