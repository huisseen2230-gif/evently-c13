import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/ui/create_event_screen/create_event_screen.dart';
import 'package:evently/ui/home_screen/taps/homeTap/home_tap.dart';
import 'package:evently/ui/home_screen/taps/loveTap/love_tap.dart';
import 'package:evently/ui/home_screen/taps/mapTap/map_tap.dart';
import 'package:evently/ui/home_screen/taps/profileTap/profile_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home" ;
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0 ;
  List<Widget> taps = [
    HomeTap(),
    MapTap(),
    LoveTap(),
    ProfileTap()
  ] ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    bottomNavigationBar: BottomNavigationBar(
      selectedLabelStyle: TextStyle(
          color: Colors.white ,
          fontWeight: FontWeight.w700,
          fontSize: 12
      ),
      unselectedLabelStyle: TextStyle(
          color: Colors.white ,
          fontWeight: FontWeight.w700,
          fontSize: 12
      ),
      unselectedItemColor: Colors.white,
      selectedItemColor: Colors.white,
      backgroundColor: Theme.of(context).colorScheme.primary,
        currentIndex: selectedIndex ,
        onTap: (index){
        selectedIndex = index ;
        setState(() {

        });
        },
        items: [
      BottomNavigationBarItem(
          icon: SvgPicture.asset(AssetsManager.homeUnselected),
          activeIcon: SvgPicture.asset(AssetsManager.homeSelected),
          label: "home" ,
      ),
      BottomNavigationBarItem(
          icon: SvgPicture.asset(AssetsManager.mapUnselected),
          activeIcon: SvgPicture.asset(AssetsManager.mapSelected),
          label: "map" ,
      ),
      BottomNavigationBarItem(
          icon: SvgPicture.asset(AssetsManager.heartUnselected),
          activeIcon: SvgPicture.asset(AssetsManager.heartSelected),
          label: "Love" ,
      ),
      BottomNavigationBarItem(
          icon: SvgPicture.asset(AssetsManager.profileUnselected),
          activeIcon: SvgPicture.asset(AssetsManager.profileSelected),
          label: "profile" ,
      ),
    ],
    ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
          Navigator.pushNamed(context, CreateEventScreen.routeName);
          },
          shape: StadiumBorder(
          side: BorderSide(
            color: Colors.white,
            width: 5,
          )
      ),
          child: Icon(
            Icons.add,
            size: 40,
          ),
      ),
      floatingActionButtonLocation:FloatingActionButtonLocation.centerDocked ,
      body: taps[selectedIndex],
    );
  }
}
