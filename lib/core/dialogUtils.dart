import 'package:evently/core/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gap/gap.dart';

class DialogUtils {
  static showLoadingDialog(BuildContext context){
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Loading...",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Gap(10),
              CircularProgressIndicator(
             color:  Theme.of(context).colorScheme.primary,
              )
            ],
          ),
        ),
    );
  }
  static showMessageDialog({required BuildContext context,
  required String message,
  required String positiveBtnTitle,
  required void Function() positiveBtnClick,
  String? negativeBtnTitle,
  void Function()? negativeBtnClick,
  }){
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(
            message,
            style: Theme.of(context).textTheme.titleMedium,
          ) ,
          actions: [
            TextButton(
                onPressed: positiveBtnClick,
                child: Text(positiveBtnTitle)),
            if(negativeBtnTitle!=null)
            TextButton(
                onPressed: negativeBtnClick,
                child: Text(negativeBtnTitle)),
          ],
        )
    );
  }
  static showToast(String message){
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: ColorManager.lightPrimary,
        textColor: Colors.white,
        fontSize: 16.0
    );
  }
}