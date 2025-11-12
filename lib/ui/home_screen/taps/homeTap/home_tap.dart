import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/providers/userProvider.dart';
import 'package:evently/ui/home_screen/taps/homeTap/event%20widget.dart';
import 'package:evently/ui/home_screen/taps/homeTap/widgets/AllEvents.dart';
import 'package:evently/ui/home_screen/taps/homeTap/widgets/BirthdayEvents.dart';
import 'package:evently/ui/home_screen/taps/homeTap/widgets/BookEvents.dart';
import 'package:evently/ui/home_screen/taps/homeTap/widgets/SportEvents.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../core/asset_manager.dart';

class HomeTap extends StatefulWidget {
  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {
  int selectedIndex = 0 ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context);
    return
      DefaultTabController(
        length: 4,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 40,
                horizontal: 16
              ),
              decoration: BoxDecoration(
                 borderRadius:  BorderRadius.only(
                    bottomRight:Radius.circular(24),
                    bottomLeft: Radius.circular(24),
                  ),
                color: Theme.of(context).colorScheme.primary
              ),
            child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome Back ✨",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400
              ),),
            userProvider.isLoading
            ?Center(child: CircularProgressIndicator(color: Colors.white,),)
            :Text(userProvider.user?.name??"data unavailable",style: Theme.of(context).textTheme.headlineMedium,),
            Gap(8),
            Row(
              children: [
                SvgPicture.asset(AssetsManager.mapUnselected),
                Text("Cairo , Egypt",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
            TabBar(
              dividerHeight: 0,
              onTap: (index){
              selectedIndex = index ;
              setState(() {

              });
              },
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(46),
              ),
                tabs:[
              Tab(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white
                    ),
                      borderRadius: BorderRadius.circular(46)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AssetsManager.allIcon,
                        colorFilter: ColorFilter.mode(
                            selectedIndex==0
                                ?ColorManager.lightPrimary
                                :Colors.white
                            , BlendMode.srcIn
                        ),
                        height: 24,
                        width: 24,
                      ),
                      Gap(5),
                      Text("all"),
                    ],
                  ),
                ),
              ),
              Tab(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.white
                      ),
                      borderRadius: BorderRadius.circular(46)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AssetsManager.birthdayIcon,
                      colorFilter: ColorFilter.mode(
                          selectedIndex==1
                              ?ColorManager.lightPrimary
                              :Colors.white
                          , BlendMode.srcIn
                      ),
                        height: 24,
                        width: 24,
                      ),
                      Gap(5),
                      Text("birthday"),
                    ],
                  ),
                ),
              ),
              Tab(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.white
                      ),
                      borderRadius: BorderRadius.circular(46)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AssetsManager.sportsIcon,
                        colorFilter: ColorFilter.mode(
                            selectedIndex==2
                                ?ColorManager.lightPrimary
                                :Colors.white
                            , BlendMode.srcIn
                        ),
                        height: 24,
                        width: 24,
                      ),
                      Gap(5),
                      Text("Sports"),
                    ],
                  ),
                ),
              ),
              Tab(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.white
                      ),
                     borderRadius: BorderRadius.circular(46)
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(AssetsManager.bookIcon,
                        colorFilter: ColorFilter.mode(
                            selectedIndex==3
                                ?ColorManager.lightPrimary
                                :Colors.white
                            , BlendMode.srcIn
                        ),
                        height: 24,
                        width: 24,
                      ),
                      Gap(5),
                      Text("Book club"),
                    ],
                  ),
                ),
              ),
            ]
            ),
          ],
        ),
        ),
            Expanded(
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 16),
                child: TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                    children: [
                      AllEvents(),
                      BirthdayEvents(),
                      SportEvents(),
                      BookEvents()
                ]),
              ),
            )
          ],
            ),
      );
  }
}
