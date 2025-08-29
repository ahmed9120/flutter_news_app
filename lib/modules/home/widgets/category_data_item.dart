import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/theme_manager/color_pallete.dart';

import '../../../network/api_requests.dart';
import '../models/category_date.dart';

class CategoryDataItem extends StatelessWidget {
  CategoryDataItem({super.key, required this.categoryData, required this.index, required this.onTap});
  final CategoryData categoryData;
  final int index;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    var theme= Theme.of(context);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 220,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(categoryData.image),fit: BoxFit.cover),
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        Positioned(
          bottom: 20,
            right: index%2==0?16:null,
            left: index%2==0?null:16,
            child: Container(
          padding: EdgeInsets.symmetric(),
          decoration: BoxDecoration(
            color: ColorPallete.homeViewBackgroundColor,
            borderRadius: BorderRadius.circular(84),
          ),
          child: Bounceable(
            onTap: (){
              onTap(categoryData);
            },
            child: Directionality(
              textDirection: index%2==0?TextDirection.ltr:TextDirection.rtl,
              child: Row(
                children: [
                  SizedBox(width: 16,),
                  Text("View All", style: theme.textTheme.headlineSmall!.copyWith(color: Colors.white),),
                  SizedBox(width: 10,),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.arrow_forward_ios_outlined,color: ColorPallete.darkBackgroundColor,),
                  )
                ],
              ),
            ),
          ),
        )
        )
      ],
    );
  }
}
