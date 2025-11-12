import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/constants.dart';
import 'package:evently/core/dialogUtils.dart';
import 'package:evently/core/reusable_components/custom_button.dart';
import 'package:evently/core/reusable_components/custom_feild.dart';
import 'package:evently/model/Event.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../core/asset_manager.dart';
import '../../core/color_manger.dart';

class CreateEventScreen extends StatefulWidget {
  static const String routeName = "create event screen" ;
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  int selectedIndex = 0 ;
  late TextEditingController titleController ;
  late TextEditingController descController ;
  GlobalKey<FormState> formKey = GlobalKey<FormState>() ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleController = TextEditingController() ;
    descController = TextEditingController() ;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    descController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height ;
    return Scaffold(
    appBar: AppBar(
      title: Text(
        "Create event"
      ),
    ),
      body: DefaultTabController(
        length: 3,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: height*0.25 ,
                    child: TabBarView(children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          AssetsManager.birthdayCard,
                          height: height*0.25,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          AssetsManager.sportsCard,
                          height: height*0.25,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          AssetsManager.bookClubCard,
                          height: height*0.25,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ]),
                  ),
                  Gap(16),
                  TabBar(
                      dividerHeight: 0,
                      onTap: (index){
                        selectedIndex = index ;
                        setState(() {

                        });
                      },
                      tabAlignment: TabAlignment.start,
                      isScrollable: true,
                      labelColor: Colors.white,
                      unselectedLabelColor: ColorManager.lightPrimary,
                      indicator: BoxDecoration(
                        color: ColorManager.lightPrimary,
                        borderRadius: BorderRadius.circular(46),
                      ),
                      tabs:[
                        Tab(
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: ColorManager.lightPrimary
                                ),
                                borderRadius: BorderRadius.circular(46)
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(AssetsManager.birthdayIcon,
                                  colorFilter: ColorFilter.mode(
                                      selectedIndex==0
                                          ?Colors.white
                                          :ColorManager.lightPrimary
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
                                    color: ColorManager.lightPrimary
                                ),
                                borderRadius: BorderRadius.circular(46)
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(AssetsManager.sportsIcon,
                                  colorFilter: ColorFilter.mode(
                                      selectedIndex==1
                                          ?Colors.white
                                          :ColorManager.lightPrimary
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
                                    color: ColorManager.lightPrimary
                                ),
                                borderRadius: BorderRadius.circular(46)
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(AssetsManager.bookIcon,
                                  colorFilter: ColorFilter.mode(
                                      selectedIndex==2
                                          ?Colors.white
                                          :ColorManager.lightPrimary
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
                  Gap(16),
                  Text("Title",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500
                  ),
                  ),
                  Gap(8),
                  CustomField(
                      hint: "Event title",
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return StringsManager.shouldNotEmpty.tr() ;
                        }
                        return null ;
                      },
                      keyboard: TextInputType.text,
                      prefix: AssetsManager.titleIcon,
                      controller: titleController
                  ),
                  Gap(16),
                  Text("Description",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                  Gap(8),
                  CustomField(
                      hint: "Event description ",
                      validator: (value){
                        if(value==null || value.isEmpty){
                          return StringsManager.shouldNotEmpty.tr() ;
                        }
                        return null ;
                      },
                      keyboard: TextInputType.multiline,

                      controller: descController ,
                    maxLines: 4,
                  ),
                  Gap(16),
                  Row(
                    children: [
                      Icon(Icons.calendar_month),
                      Gap(5),
                      Text("Event Date",
                      style: TextStyle(
                        fontSize: 16,

                      ),
                      ),
                      Spacer(),
                      TextButton(
                          onPressed: (){
                            chooseEventDate();
                          },
                          child: Text(selectedDate!=null
                              ?"${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
                              :"Choose Date",
                            style: TextStyle(
                            fontSize: 16,

                          ),))
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.access_time),
                      Gap(5),
                      Text("Event Time",
                      style: TextStyle(
                        fontSize: 16,

                      ),
                      ),
                      Spacer(),
                      TextButton(
                          onPressed: (){
                            chooseEventTime();
                          },
                          child: Text(selectedTime!=null
                              ?"${selectedTime!.hourOfPeriod}:${selectedTime!.minute}${selectedTime!.period.name}"

                              :"Choose Time",
                            style: TextStyle(
                            fontSize: 16,

                          ),))
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      padding: EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: ColorManager.lightPrimary
                        )
                      )
                    ),
                      onPressed: (){

                      },
                      child: Row(
                        children: [
                          Container(
                           decoration: BoxDecoration(
                             color: ColorManager.lightPrimary,
                             borderRadius: BorderRadius.circular(8)
                           ),
                            padding:EdgeInsetsDirectional.all(12) ,
                            child: Icon(Icons.location_searching,
                              color: Colors.white,),
                          
                          ),
                          Gap(8),
                          Expanded(
                            child: Text("Choose Event Location",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16
                            ),
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios)
                        ],
                      )),
                  Gap(16),
                  Container(
                    width: double.infinity,
                    child: CustomButton(
                        title: "Add Event",
                        onPressed: (){
                          createEvent() ;
                          Navigator.pop(context);
                        }
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  DateTime? selectedDate ;
  chooseEventDate()async{
   DateTime? tempDate = await showDatePicker(
        context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)),
        initialDate: selectedDate,
    );
   if(tempDate != null){
     selectedDate = tempDate ;
     setState(() {

     });
   }
  }
  TimeOfDay? selectedTime ;
  chooseEventTime()async{
    TimeOfDay? tempTimed = await showTimePicker(
        context: context,
        initialTime: selectedTime==null?TimeOfDay.now():selectedTime!
    );
    if(tempTimed!=null){
      selectedTime = tempTimed ;
      setState(() {

      });
    }
  }
  createEvent()async{
    if(formKey.currentState!.validate()){
      if(selectedDate!=null && selectedTime!= null){
        DateTime eventDate = DateTime(
          selectedDate!.year,
          selectedDate!.month,
          selectedDate!.day,
          selectedTime!.hour,
          selectedTime!.minute,
        );
        DialogUtils.showLoadingDialog(context);
        await FireStoreHandler.createEvent(Event(
            title: titleController.text,
            description: descController.text,
            date: Timestamp.fromDate(eventDate),
            userId: FirebaseAuth.instance.currentUser!.uid,
            category: getSelectedCategory()
        ));
        Navigator.pop(context);
        DialogUtils.showToast("Event created successfully");
      }else{
        DialogUtils.showToast("Please enter date and time");
      }
    }
  }
 String getSelectedCategory(){
    if(selectedIndex==0){
      return birthdayCategory ;
    } else if(selectedIndex==1){
      return sportCategory ;
    }else{
      return bookCategory ;
    }
  }
}
