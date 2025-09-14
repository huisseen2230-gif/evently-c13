import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguageToggle extends StatefulWidget {
  const LanguageToggle ({super.key});

  @override
  State<LanguageToggle> createState() => _LanguageToggleState();
}

class _LanguageToggleState extends State<LanguageToggle> {
  int currentValue = 0 ;
  @override
  Widget build(BuildContext context) {
    return   AnimatedToggleSwitch<int>.rolling(
      current: currentValue,
      values: [0, 1],
      onChanged: (newValue){
       setState(() {
         currentValue = newValue ;
       });
      },
      iconOpacity: 1,
      iconList: [
        SvgPicture.asset(AssetsManager.englishIcon,
          height: 30,
          width: 30,
        ),
        SvgPicture.asset(AssetsManager.arabicIcon,
          height: 30,
          width: 30,
        ),
      ],
      style: ToggleStyle(
        borderColor: Theme.of(context).colorScheme.primary,
        indicatorColor: Theme.of(context).colorScheme.primary ,
      ),
    );
  }
}
