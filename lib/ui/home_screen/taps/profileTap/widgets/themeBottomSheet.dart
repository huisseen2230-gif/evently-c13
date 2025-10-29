import 'package:easy_localization/easy_localization.dart';
import 'package:evently/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../../core/color_manger.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider provider = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(provider.currentTheme==ThemeMode.dark
                  ?"Dark"
                  :"Light",style: Theme.of(context).textTheme.titleMedium,),
              Icon(Icons.check,
                size: 40,
                color: ColorManager.lightPrimary,
              )
            ],
          ),
          Gap(16),
          InkWell(
            onTap: (){
              provider.currentTheme==ThemeMode.dark
                  ?provider.changeTheme(ThemeMode.light)
                  :provider.changeTheme(ThemeMode.dark);
            },
            child: Text(provider.currentTheme!=ThemeMode.dark
                ?"Dark"
                :"Light",style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.black,fontSize: 18),),
          )
        ],
      ),
    );;
  }
}
