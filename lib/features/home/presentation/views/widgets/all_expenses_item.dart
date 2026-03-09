import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/model/all_expenses_item_model.dart';

import 'active_all_expenses_item.dart';
import 'in_active_all_expenses_item.dart';

class AllExpensesItem extends StatelessWidget {
  const AllExpensesItem({super.key, required this.allExpensesItemModel, required this.isSelected});
  final AllExpensesItemModel allExpensesItemModel;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return isSelected ? ActiveAllExpensesItem(allExpensesItemModel: allExpensesItemModel): InActiveAllExpensesItem(allExpensesItemModel: allExpensesItemModel);
  }
}




