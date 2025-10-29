
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/core/reusable_components/custom_button.dart';
import 'package:evently/ui/start_screen/widget/language_toggle.dart';
import 'package:evently/ui/start_screen/widget/theme_button.dart';
import 'package:evently/ui/start_screen/widget/toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class StartScreen extends StatelessWidget {
  static const String routeName = "screen start" ;
  const StartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Image.asset(AssetsManager.logo),
    ),
      body: Container(
        padding: EdgeInsets.symmetric(
          vertical: 28 ,
          horizontal: 16
        ),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child:
                Align(
                  alignment: Alignment.center,
                    child: Image.asset(AssetsManager.bingCreative1))),
                Text(StringsManager.personalizeExp.tr(),
                    style: Theme.of(context).textTheme.titleMedium
                ),
                Gap(28),
                Text(StringsManager.startDesc.tr(),style:
                Theme.of(context).textTheme.titleSmall,),
                Gap(28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(StringsManager.language.tr() , style:
                    Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500 ,
                    ),),
                    LanguageToggle(),
                  ],
                ),
                Gap(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(StringsManager.theme.tr() , style:
                    Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500 ,
                    ),),
                    ThemeButton(),
                  ],
                ),
                Gap(28),
              ],
            ),
          ),
          CustomButton(
            title: StringsManager.letsStart.tr(),
            onPressed: (){
              
            },
          ),
          ],
        ),
      )
    );
  }
}
