import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/app_style.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/core/prefs_helper.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/providers/theme_provider.dart';
import 'package:evently/providers/userProvider.dart';
import 'package:evently/ui/create_event_screen/create_event_screen.dart';
import 'package:evently/ui/forget%20password/screen/forget_password_screen.dart';
import 'package:evently/ui/home_screen/screen/home_screen.dart';
import 'package:evently/ui/login_screen/screen/login_screen.dart';
import 'package:evently/ui/register/screen/register_screen.dart';
import 'package:evently/ui/start_screen/screen/start_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions
        .currentPlatform,
  );
  await PrefsHelper.init() ;
  await EasyLocalization.ensureInitialized();
  runApp(
      EasyLocalization(
      supportedLocales:
      [Locale('en'),
       Locale('ar')],
      path: 'assets/translations', // <-- change the path of the translation files
      fallbackLocale: Locale('en'),
      child: ChangeNotifierProvider(

          create:(context)=>ThemeProvider()..initTheme(),
          child: const MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false ,
      title: 'Flutter Demo',
      theme: AppStyle.lightTheme ,
      darkTheme: AppStyle.darkTheme,
      themeMode:themeProvider.currentTheme,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routes: {
      StartScreen.routeName:(_)=>StartScreen(),
      RegisterScreen.routeName:(_)=>RegisterScreen(),
      LoginScreen.routeName:(_)=>LoginScreen(),
      ForgetPasswordScreen.routeName:(_)=>ForgetPasswordScreen(),
      HomeScreen.routeName:(_)=>ChangeNotifierProvider(
          create: (context) => UserProvider()..getUser(),
          child: HomeScreen()),
      CreateEventScreen.routeName:(_)=>CreateEventScreen(),
      },
      initialRoute: FirebaseAuth.instance.currentUser==null
          ?LoginScreen.routeName
          :HomeScreen.routeName,
    );
  }
}




