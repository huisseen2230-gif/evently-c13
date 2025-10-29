import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/constants.dart';
import 'package:evently/core/dialogUtils.dart';
import 'package:evently/core/reusable_components/custom_button.dart';
import 'package:evently/core/reusable_components/custom_feild.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});
static const String routeName = "Forget password" ;

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late TextEditingController emailController ;
  GlobalKey<FormState> formKey = GlobalKey<FormState>() ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController= TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose() ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          StringsManager.forgetPassword.tr(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SvgPicture.asset(AssetsManager.changeSettings),
                Gap(24),
                CustomField(
                    validator: (value){
                      if(value==null || value.isEmpty){
                        return StringsManager.shouldNotEmpty.tr() ;
                      }
                      if(!RegExp(emailRegex).hasMatch(value)){
                        return StringsManager.emailNotValid.tr() ;
                      }
                      return null ;
                    },
                    keyboard: TextInputType.emailAddress,
                    hint: StringsManager.email.tr(),
                    prefix: AssetsManager.emailIcon,
                    controller: emailController
                ),
                Gap(24),
              CustomButton(
                  title: StringsManager.resetPassword.tr(),
                  onPressed: ()async{
                  if(formKey.currentState!.validate()){
                    DialogUtils.showLoadingDialog(context);
                    await FirebaseAuth.instance
                   .sendPasswordResetEmail(email: emailController.text);
                    Navigator.pop(context);
                  DialogUtils.showToast("Check your email")  ;
                  }
                  }
              )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
