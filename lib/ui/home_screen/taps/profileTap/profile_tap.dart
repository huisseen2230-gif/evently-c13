import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/providers/theme_provider.dart';
import 'package:evently/providers/userProvider.dart';
import 'package:evently/ui/home_screen/taps/profileTap/widgets/languageBottomsSheet.dart';
import 'package:evently/ui/home_screen/taps/profileTap/widgets/themeBottomSheet.dart';
import 'package:evently/ui/login_screen/screen/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/asset_manager.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});

  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context) ;
    ThemeProvider provider = Provider.of<ThemeProvider>(context) ;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
              vertical: 40,
              horizontal: 16
          ),
          decoration: BoxDecoration(
              borderRadius:  BorderRadius.only(
                bottomLeft: Radius.circular(24),
              ),
              color: Theme.of(context).colorScheme.primary
          ),
          child: Row(
            children: [
              Container(
                height: 124,
                width: 124,
                decoration: BoxDecoration(
                    color: Colors.white,
                  borderRadius: BorderRadiusDirectional.only(
                    topEnd: Radius.circular(1000),
                    bottomStart: Radius.circular(1000),
                    bottomEnd: Radius.circular(1000),
                  )
                ),
                child: Icon(Icons.person,size: 50,color: Colors.grey,),
              ),
              Gap(16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    userProvider.isLoading
                        ?Center(child: CircularProgressIndicator(color: Colors.white,),)
                        :Text(userProvider.user?.name??"data unavailable",
                      style: Theme.of(context).textTheme.headlineMedium,),
                    Gap(8),
                    Text(FirebaseAuth.instance.currentUser?.email??"No user found",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 24,
              horizontal: 16
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text(StringsManager.language,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.black),
              ),
              Gap(16),
              InkWell(
                onTap: (){
                  showModalBottomSheet(
                      context: context,
                      builder: (context) => LanguageBottomsSheet(),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: ColorManager.lightPrimary
                    )
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(context.locale.languageCode=="ar"
                          ?"العربية"
                          :"English",style: Theme.of(context).textTheme.titleMedium,),
                      Icon(Icons.arrow_drop_down,
                        size: 30,
                        color: ColorManager.lightPrimary,
                      )
                    ],
                  ),
                ),
              ),
                Gap(16),
                Text(StringsManager.theme,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.black),
                ),
                Gap(16),
                InkWell(
                  onTap: (){
                    showModalBottomSheet(
                        context: context,
                        builder: (context) => ThemeBottomSheet(),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: ColorManager.lightPrimary
                        )
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(provider.currentTheme==ThemeMode.dark
                            ?"Dark"
                            :"Light",style: Theme.of(context).textTheme.titleMedium,),
                        Icon(Icons.arrow_drop_down,
                          size: 30,
                          color: ColorManager.lightPrimary,
                        )
                      ],
                    ),
                  ),
                ),
                Spacer(),
                ElevatedButton(
                    onPressed: (){
                    FirebaseAuth.instance.signOut();
                    Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)
                      )
                    ),
                    child: Row(
                      children: [
                      Icon(Icons.logout,color: Colors.white,),
                      Gap(8),
                      Text("Logout",style: TextStyle(
                        color: Colors.white
                      ),),
                      ],
                    )
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
