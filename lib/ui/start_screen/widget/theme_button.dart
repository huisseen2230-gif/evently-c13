import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/app_style.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/prefs_helper.dart';
import 'package:evently/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ThemeButton extends StatefulWidget {
  const ThemeButton ({super.key});

  @override
  State<ThemeButton> createState() => _ThemeButtonState();
}

class _ThemeButtonState extends State<ThemeButton> {
  int currentValue = 0 ;
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
      if (PrefsHelper.getTheme()) {
        currentValue = 0;
      } else {
        currentValue = 1;
      }
      setState(() {

      });
    });
  }
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return   AnimatedToggleSwitch<int>.rolling(
      current: currentValue,
      values: [0, 1],
      onChanged: (newValue){
        setState(() {
          currentValue = newValue ;
          currentValue == 0
          ?themeProvider.changeTheme(ThemeMode.light)
          :themeProvider.changeTheme(ThemeMode.dark);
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
