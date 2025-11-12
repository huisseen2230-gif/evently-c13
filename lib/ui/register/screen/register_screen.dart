import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/FireStoreHandler.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/core/constants.dart';
import 'package:evently/core/dialogUtils.dart';
import 'package:evently/core/firebaseCodes.dart';
import 'package:evently/core/reusable_components/custom_button.dart';
import 'package:evently/core/reusable_components/custom_feild.dart';
import 'package:evently/ui/home_screen/screen/home_screen.dart';
import 'package:evently/ui/start_screen/widget/language_toggle.dart';
import 'package:firebase_auth/firebase_auth.dart' as myUser ;
import 'package:evently/model/User.dart'  ;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../../../core/Strings_Manager.dart';
import '../../../core/asset_manager.dart';
import '../../../core/reusable_components/custom_button.dart';
import '../../start_screen/widget/language_toggle.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = "register" ;
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController nameController ;
  late TextEditingController emailController ;
  late TextEditingController passwordController ;
  late TextEditingController rePasswordController ;
  GlobalKey<FormState> formKey = GlobalKey<FormState>() ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = TextEditingController() ;
    emailController = TextEditingController() ;
    passwordController= TextEditingController() ;
    rePasswordController= TextEditingController() ;
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose() ;
    emailController.dispose() ;
    passwordController.dispose() ;
    rePasswordController.dispose() ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text(StringsManager.register.tr(),),
    ),
    body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 ,vertical: 8),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AssetsManager.logoLogin),
              SizedBox(height: 24,),
              CustomField(
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return StringsManager.shouldNotEmpty.tr() ;
                    }
                    return null ;
                  },
                  keyboard: TextInputType.name,
                  hint: StringsManager.name.tr(),
                  prefix: AssetsManager.nameIcon,
                  controller: nameController
              ),
              SizedBox(height: 16,),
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
              SizedBox(height: 16,),
              CustomField(
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return StringsManager.shouldNotEmpty.tr() ;
                    }
                    if(value.length<8){
                      return StringsManager.at_least_eight.tr() ;
                    }
                    return null ;
                  },
                  isObscured: true,
                  keyboard: TextInputType.visiblePassword,
                  hint: StringsManager.password.tr(),
                  prefix: AssetsManager.passwordIcon,
                  controller: passwordController
              ),
              SizedBox(height: 16,),
              CustomField(
                  validator: (value){
                    if(value!=passwordController.text){
                      return StringsManager.dont_match.tr();
                    }
                    return null ;
                  },
                  isObscured: true,
                  keyboard: TextInputType.visiblePassword,
                  hint: StringsManager.rePassword.tr(),
                  prefix: AssetsManager.passwordIcon,
                  controller: rePasswordController
              ),
              SizedBox(height: 16,),
              Container(
                width: double.infinity,
                child: CustomButton(
                    title: StringsManager.createAccount.tr(),
                    onPressed: (){
                    createAccount() ;
                    }
                ),
              ),
              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      StringsManager.alreadyHaveAccount.tr(),

                  ),
                  TextButton(
                      onPressed: (){

                      },
                      child: Text(StringsManager.login.tr(),
                        style:  Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ColorManager.lightPrimary,
                          decoration: TextDecoration.underline,
                          decorationColor: ColorManager.lightPrimary,
                        ) ,
                      ),
                  ),
                ],
              ),
              SizedBox(height: 24,),
              LanguageToggle(),
            ],
          ),
        ),
      ),
    ),
    );
  }
  createAccount()async{
    if(formKey.currentState!.validate()){
      try{
        DialogUtils.showLoadingDialog(context);
        var credential = await myUser.FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );
       await FireStoreHandler.AddUser(User(
         id: credential.user!.uid,
         email: emailController.text,
          name: nameController.text,
         favorites: []
        ));
        Navigator.pop(context);
        Navigator.pushNamedAndRemoveUntil(context, HomeScreen.routeName, (route) => false,);
      }on myUser.FirebaseAuthException catch(e){
        Navigator.pop(context);
      if(e.code == FirebaseAuthCodes.weakPass){
      DialogUtils.showMessageDialog(
          context: context, message: "The password provided is too weak",
          positiveBtnTitle: "OK",
          positiveBtnClick: (){
          Navigator.pop(context);
          }
      );
      }
      else if(e.code == FirebaseAuthCodes.emailAlreadyInUse){
        DialogUtils.showMessageDialog(
            context: context, message: "The account already exists for that email",
            positiveBtnTitle: "OK",
            positiveBtnClick: (){
              Navigator.pop(context);
            }
        );
      }
      }catch(e){
        Navigator.pop(context);
        DialogUtils.showMessageDialog(
            context: context, message: e.toString(),
            positiveBtnTitle: "OK",
            positiveBtnClick: (){
              Navigator.pop(context);
            }
        );
      }
    }
  }
}
