import 'package:flutter/material.dart';
import 'package:response_dashboard/core/utils/app_style.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/custom_background.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/dots_indicator.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/my_card_page_view.dart';

class MyCardSection extends StatefulWidget {
  const MyCardSection({super.key});

  @override
  State<MyCardSection> createState() => _MyCardSectionState();
}


class _MyCardSectionState extends State<MyCardSection> {
  late PageController pageController;
  int currentPageIndex=0;
  @override
  void initState() {
    pageController = PageController();
    pageController.addListener((){
      currentPageIndex =pageController.page!.round();
      setState(() {
        
      });
    });
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Card',style: AppStyles.styleSemiBold20(context).copyWith(color: Color(0xff064061)),),
        SizedBox(height: 20,),
        MyCardPageView(pageController: pageController,),
        SizedBox(height: 18,),
        DotsIndicator(currentPageIndex: currentPageIndex,)
      ],
    );
  }
}
