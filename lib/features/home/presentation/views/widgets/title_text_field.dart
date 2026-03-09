import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import 'custom_text_field.dart';

class TitleTextField extends StatelessWidget {
  const TitleTextField({super.key, required this.hint, required this.title});
  final String hint,title;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppStyles.styleMedium16(context).copyWith(
            color: Color(0xff064061)),),
        SizedBox(height: 12,),
        CustomTextField(hint: hint,),
      ],
    );
  }
}