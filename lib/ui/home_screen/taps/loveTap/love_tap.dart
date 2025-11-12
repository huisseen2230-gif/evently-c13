import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/reusable_components/custom_feild.dart';
import 'package:evently/ui/home_screen/taps/homeTap/event%20widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../model/Event.dart';

class LoveTap extends StatefulWidget {
  const LoveTap({super.key});

  @override
  State<LoveTap> createState() => _LoveTapState();
}

class _LoveTapState extends State<LoveTap> {
  late TextEditingController searchController ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    searchController = TextEditingController() ;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    searchController.dispose() ;
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          children: [
            CustomField(
                hint: "Search",
                validator: (value){
                  return null ;
                },
                keyboard: TextInputType.text,
                prefix: AssetsManager.searchIcon,
                controller: searchController
            ),
            Gap(16),
             Expanded(
               child:FutureBuilder(
                 future: FireStoreHandler.getMyWishList(
                   FirebaseAuth.instance.currentUser!.uid
                 ),
                 builder: (context, snapshot) {
                   if (snapshot.connectionState == ConnectionState.waiting) {
                     return Center(child: CircularProgressIndicator(),);
                   } else if (snapshot.hasError) {
                     return Text(snapshot.error!.toString());
                   } else {
                     List<Event> events = snapshot.data ?? [];
                     return events.isEmpty
                         ?const Center(child: Text("There is no events"))
                         :ListView.separated(itemBuilder: (context, index) =>
                         EventWidget(event: events[index],),
                         separatorBuilder: (context, index) => Gap(16),
                         itemCount: events.length
                     );
                   }
                 },
               )
             ),
          ],
        ),
      ),
    );
  }
}
