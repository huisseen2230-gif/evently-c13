import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EventWidget extends StatelessWidget {
  const EventWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height ;
    return Container(
      height: height*0.25,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
            image:AssetImage(AssetsManager.birthdayCard) ,
        ),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onPrimary,
                borderRadius: BorderRadius.circular(8)
              ),
              child: Column(
                children: [
                  Text("21",style: Theme.of(context).textTheme.titleMedium,),
                  Text("jon",style: Theme.of(context).textTheme.titleMedium)
                ],
              ) ,
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4)
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text("This is a Birthday Party ",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  SvgPicture.asset(AssetsManager.heartSelected,
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                      ColorManager.lightPrimary, BlendMode.srcIn
                  ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
