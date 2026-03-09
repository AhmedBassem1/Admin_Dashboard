import 'package:flutter/material.dart';

import '../../../model/icome_details_model.dart';
import 'income_details_item.dart';

class IncomeDetails extends StatelessWidget {
  const IncomeDetails({super.key});
  static final items = [
    IncomeDetailsModel(
        color: const Color(0xFF208BC7), title: 'Design service', present: '%40'),
    IncomeDetailsModel(
        color:  Color(0xFF4DB7F2), title: 'Design product', present: '%25'),
    IncomeDetailsModel(
        color:  Color(0xFF064060), title: 'Product royalti', present: '%20'),
    IncomeDetailsModel(color:  Color(0xFFE2DECD), title: 'Other', present: '%22'),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((e) => IncomeDetailsItem(incomeDetailsModel: e,)).toList(),
    ) ;
  }
}
