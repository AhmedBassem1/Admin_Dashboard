import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_style.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(aspectRatio: 420 / 215,
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/Mask_group.png',
              ),
              fit: BoxFit.fill
          ),
          color: Color(0xff4EB7F2),
          borderRadius: BorderRadius.circular(12),
        ),
        child:  Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              ListTile(
                title: Text('Name card',style: AppStyles.styleRegular16(context).copyWith(color: Colors.white),),
                subtitle: Text('Syah Bandi',style: AppStyles.styleMedium20(context).copyWith(color: Colors.white),),
                trailing: SvgPicture.asset('assets/images/gallery.svg'),
              ),
              Expanded(child: SizedBox()),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('0918 8124 0042 8129', style: AppStyles.styleSemiBold24(context).copyWith(color: Colors.white),),
                    Text('12/20 - 124',style: AppStyles.styleRegular16(context).copyWith(color: Colors.white),),
                  ],
                ),
              ),
              Flexible(child: SizedBox(height: 54 - 28,))

            ],
          ),
        ),
      ),
    );
  }
}