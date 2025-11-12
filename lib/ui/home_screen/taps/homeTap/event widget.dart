
import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/core/constants.dart';
import 'package:evently/core/dialogUtils.dart';
import 'package:evently/model/Event.dart';
import 'package:evently/providers/userProvider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventWidget extends StatefulWidget {
  final Event event ;
  const EventWidget({super.key,required this.event});

  @override
  State<EventWidget> createState() => _EventWidgetState();
}

class _EventWidgetState extends State<EventWidget> {
  @override
  Widget build(BuildContext context) {
    UserProvider userProvider = Provider.of<UserProvider>(context) ;
    List<String> userFavoritesIds =
        userProvider.user?.favorites??[];
    double height = MediaQuery.of(context).size.height ;
    return Container(
      height: height*0.25,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
            image:AssetImage(getImageByCategory()) ,
        ),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onPrimary,
                borderRadius: BorderRadius.circular(8)
              ),
              child: Column(
                children: [
                  Text(widget.event.date!.toDate().day.toString(),style: Theme.of(context).textTheme.titleMedium,),
                  Text(DateFormat.MMM().format(widget.event.date!.toDate()),style: Theme.of(context).textTheme.titleMedium)
                ],
              ) ,
            ),
            Container(

              width: double.infinity,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4)
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(widget.event.title??"There is no title",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  InkWell(
                    onTap: ()async {

                      if (userFavoritesIds.contains(widget.event.id)) {
                        DialogUtils.showLoadingDialog(context);
                        await FireStoreHandler.removeFromFavorite(
                            FirebaseAuth.instance.currentUser!.uid,
                            widget.event.id!
                        );
                        setState(() {

                        });
                        userProvider.user?.favorites?.remove(widget.event.id??"");
                        await FireStoreHandler.updateUserFavorites(
                            FirebaseAuth.instance.currentUser!.uid,
                            userProvider.user?.favorites??[]
                        );
                        Navigator.pop(context);
                      } else {
                          DialogUtils.showLoadingDialog(context);
                          await FireStoreHandler.addToFavorite(
                              FirebaseAuth.instance.currentUser!.uid,
                              widget.event
                          );
                          setState(() {

                          });
                          userProvider.user?.favorites?.add(widget.event.id??"");
                          await FireStoreHandler.updateUserFavorites(
                              FirebaseAuth.instance.currentUser!.uid,
                              userProvider.user?.favorites??[]
                          );
                          Navigator.pop(context);
                      }
                    },
                    child: SvgPicture.asset
                      (userFavoritesIds.contains(widget.event.id)
                        ?AssetsManager.heartSelected
                        :AssetsManager.heartUnselected,
                    height: 24,
                    width: 24,
                    colorFilter: ColorFilter.mode(
                        ColorManager.lightPrimary, BlendMode.srcIn
                    ),
                    )
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  String getImageByCategory(){
    if(widget.event.category==sportCategory){
      return AssetsManager.sportsCard ;
    }
    else if(widget.event.category==birthdayCategory){
      return AssetsManager.birthdayCard;
    }else{
      return AssetsManager.bookClubCard;
    }
  }
}
