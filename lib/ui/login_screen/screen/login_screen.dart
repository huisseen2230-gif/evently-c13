import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/SignInWithGoogle.dart';
import 'package:evently/core/Strings_Manager.dart';
import 'package:evently/core/asset_manager.dart';
import 'package:evently/core/color_manger.dart';
import 'package:evently/core/constants.dart';
import 'package:evently/core/dialogUtils.dart';
import 'package:evently/core/firebaseCodes.dart';
import 'package:evently/core/reusable_components/custom_button.dart';
import 'package:evently/core/reusable_components/custom_feild.dart';
import 'package:evently/ui/forget%20password/screen/forget_password_screen.dart';
import 'package:evently/ui/home_screen/screen/home_screen.dart';
import 'package:evently/ui/register/screen/register_screen.dart';
import 'package:evently/ui/start_screen/widget/language_toggle.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = "login" ;
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController emailController ;
  late TextEditingController passwordController ;
  GlobalKey<FormState> formKey = GlobalKey<FormState>() ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController() ;
    passwordController= TextEditingController() ;}
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose() ;
    passwordController.dispose() ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                      onPressed: (){
                      Navigator.of(context).pushNamed(ForgetPasswordScreen.routeName);
                      },
                      child: Text(StringsManager.forgetPassword.tr(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.italic,
                        color: ColorManager.lightPrimary,
                        decoration: TextDecoration.underline,
                        decorationColor: ColorManager.lightPrimary
                      ),
                      )),
                ),
                Container(
                  width: double.infinity,
                  child: CustomButton(
                      title: StringsManager.login.tr(),
                      onPressed: (){
                        signIn() ;
                      }
                  ),
                ),
                SizedBox(height: 16,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      StringsManager.dontHaveAccount.tr(),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    TextButton(
                      onPressed: (){
                      Navigator.of(context).pushNamed(RegisterScreen.routeName);
                      },
                      child: Text(StringsManager.createAccount.tr(),
                        style:  Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ColorManager.lightPrimary,
                          decoration: TextDecoration.underline,
                          decorationColor: ColorManager.lightPrimary,
                        ) ,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 34,),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    SizedBox(width: 16,),
                    Text(
                        StringsManager.or.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: ColorManager.lightPrimary,
                        ),
                    ),
                    SizedBox(width: 16,),
                    Expanded(child: Divider())
                  ],
                ),
                SizedBox(height: 24,),
                ElevatedButton(
                    onPressed: (){
                        GoogleSign.loginWithGoolge() ;
                    },
                    style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16) ,
                        side: BorderSide(
                          color: Theme.of(context).colorScheme.primary
                        )
                      )

                    ),
                    child: Row(
                    mainAxisAlignment:MainAxisAlignment.center ,
                    children: [
                      SvgPicture.asset(AssetsManager.googleIcon),
                      SizedBox(width: 10,),
                      Text(StringsManager.loginWithGoogle.tr(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ColorManager.lightPrimary ,
                      ))
                   ]
                    )),
                SizedBox(height: 24,),
                LanguageToggle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
signIn()async{
  if(formKey.currentState!.validate()){
    try {
      DialogUtils.showLoadingDialog(context);
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
      );
      Navigator.pop(context);
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
      print("user id ${credential.user?.uid}");
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      if (e.code == FirebaseAuthCodes.userNotFund) {
        DialogUtils.showMessageDialog(
            context: context, message: 'No user found for that email.',
            positiveBtnTitle: "OK",
            positiveBtnClick: (){
              Navigator.pop(context);
            }
        );
        print('No user found for that email.');
      } else if (e.code == FirebaseAuthCodes.wrongPass) {
        DialogUtils.showMessageDialog(
            context: context, message: 'Wrong password provided for that user.',
            positiveBtnTitle: "OK",
            positiveBtnClick: (){
              Navigator.pop(context);
            }
        );
        print('Wrong password provided for that user.');
      }
    }
  }
  }
}
