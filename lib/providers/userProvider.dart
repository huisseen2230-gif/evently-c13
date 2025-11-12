import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/model/User.dart' as myUser;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  myUser.User? user ;
  bool isLoading = false ;
  getUser()async{
  isLoading = true ;
  notifyListeners() ;
  user = await FireStoreHandler.getUser(FirebaseAuth.instance.currentUser!.uid);
  isLoading = false ;
  notifyListeners() ;
  }
}