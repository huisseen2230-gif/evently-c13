import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ThemeButton extends StatefulWidget {
  const ThemeButton ({super.key});

  @override
  State<ThemeButton> createState() => _ThemeButtonState();
}

class _ThemeButtonState extends State<ThemeButton> {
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
        SvgPicture.asset(AssetsManager.sunIcon,
          height: 30,
          width: 30,
          colorFilter: ColorFilter.mode(
              currentValue == 0
              ?Theme.of(context).colorScheme.onPrimaryContainer
              :Theme.of(context).colorScheme.primary,
              BlendMode.srcIn
          ),
        ),
        SvgPicture.asset(AssetsManager.moonIcon,
          height: 30,
          width: 30,
          colorFilter: ColorFilter.mode(
              currentValue == 1
                  ?Theme.of(context).colorScheme.onPrimaryContainer
                  :Theme.of(context).colorScheme.primary,
              BlendMode.srcIn
          ),
        ),
      ],
      style: ToggleStyle(
        borderColor: Theme.of(context).colorScheme.primary,
        indicatorColor: Theme.of(context).colorScheme.primary ,
      ),
    );
  }
}
