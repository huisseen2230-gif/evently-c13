import 'package:evently/core/prefs_helper.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{

  ThemeMode currentTheme = ThemeMode.light ;
  initTheme(){
    bool isDark = PrefsHelper.getTheme();
    isDark
    ?currentTheme = ThemeMode.light
    :currentTheme = ThemeMode.dark ;
  }

  changeTheme(ThemeMode newThemeMode){
  currentTheme = newThemeMode ;
  currentTheme== ThemeMode.light
  ?PrefsHelper.setTheme(true)
  :PrefsHelper.setTheme(false) ;
  notifyListeners() ;
  }
}