import 'package:flutter/material.dart';

import '../../../../../core/utils/app_images.dart';
import '../../../model/all_expenses_item_model.dart';
import 'all_expenses_item.dart';

class AllExpensesItemList extends StatefulWidget {
  const AllExpensesItemList({super.key});

  @override
  State<AllExpensesItemList> createState() => _AllExpensesItemListState();
}

class _AllExpensesItemListState extends State<AllExpensesItemList> {
  final List <AllExpensesItemModel> item =[
    AllExpensesItemModel(image: Assets.assetsImagesCardReceive, title: "Income", date: 'April 2022', price: r'$20,129'),
    AllExpensesItemModel(image: Assets.assetsImagesCardReceive, title: "Income", date: 'April 2022', price: r'$20,129'),
    AllExpensesItemModel(image: Assets.assetsImagesCardReceive, title: "Income", date: 'April 2022', price: r'$20,129'),
  ];
  int isSelectedIndex =0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(0);
            },
            child: AllExpensesItem(
              isSelected: isSelectedIndex == 0,
               allExpensesItemModel: item[0],
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(1);
            },
            child: AllExpensesItem(
              isSelected: isSelectedIndex == 1,
              allExpensesItemModel: item[1],
            ),
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              updateIndex(2);
            },
            child: AllExpensesItem(
              isSelected: isSelectedIndex == 2,
              allExpensesItemModel: item[2],
            ),
          ),
        )
      ],
    );
  }

  void updateIndex(int index) {
    setState(() {
      isSelectedIndex = index;
    });
  }
}