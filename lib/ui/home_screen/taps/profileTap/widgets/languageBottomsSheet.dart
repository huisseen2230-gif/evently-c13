import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LanguageBottomsSheet extends StatelessWidget {
  const LanguageBottomsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.locale.languageCode=="ar"
                ?"العربية"
                :"English",style: Theme.of(context).textTheme.titleMedium,),
            Icon(Icons.check,
            size: 40,
            color: ColorManager.lightPrimary,
            )
          ],
        ),
        Gap(16),
       InkWell(
         onTap: (){
           context.locale.languageCode=="ar"
               ?context.setLocale(Locale("en"))
               :context.setLocale(Locale("ar"));
         },
         child: Text(context.locale.languageCode!="ar"
             ?"العربية"
             :"English",style: Theme.of(context).textTheme.titleMedium?.copyWith(
             color: Colors.black,fontSize: 18),),
       )
        ],
      ),
    );
  }
}
