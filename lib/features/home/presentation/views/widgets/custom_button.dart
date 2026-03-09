import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.title,  this.backgroundColor, this.titleBackgroundColor});
  final String title ;
  final Color? backgroundColor , titleBackgroundColor;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:  62,
      width:  double.infinity,
      child: ElevatedButton(
        onPressed: (){},
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor ??  Color(0xff4EB7F2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(  12),
          ),
        ),
        child: Text(
          title,
          style: AppStyles.styleSemiBold16(context).copyWith(color: titleBackgroundColor ?? Colors.white),
        ),
      ),
    );
  }
}