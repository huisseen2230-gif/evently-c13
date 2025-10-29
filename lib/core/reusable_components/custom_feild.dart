import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomField extends StatefulWidget {
  String hint ;
  String? prefix ;
  TextEditingController controller ;
  TextInputType keyboard ;
  bool isObscured ;
  int maxLines ;
  String? Function(String?) validator ;
  GlobalKey<FormState> formKey = GlobalKey<FormState>() ;

 CustomField({
this.isObscured = false  ,
required this.hint,
required this.validator,
required this.keyboard,
this.prefix,
required this.controller,
this.maxLines =1
});

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  bool passwordToggle = false ;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.maxLines,
      validator: widget.validator,
      controller: widget.controller ,
      keyboardType: widget.keyboard,
      obscureText: widget.isObscured ? !passwordToggle : false,
    decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.onSecondaryContainer
        )
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondaryContainer
          )
      ),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondaryContainer
          )
      ),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: Theme.of(context).colorScheme.onSecondaryContainer
          )
      ),
      hintStyle: Theme.of(context).textTheme.bodySmall,
      hintText: widget.hint ,
      suffixIcon: widget.isObscured?IconButton(
        onPressed: (){
          setState(() {
            passwordToggle =!passwordToggle ;
          });
        },
       icon: Icon(
         passwordToggle
             ?Icons.visibility_rounded
             :Icons.visibility_off_rounded ,
         size: 24,),
        color: Theme.of(context).colorScheme.onTertiaryContainer,
      ):null,
      prefixIconConstraints: BoxConstraints(
        maxWidth:60 ,
        maxHeight:24 ,
      ),
      prefixIcon: widget.prefix==null
          ?null
          :Padding(
        padding:EdgeInsets.symmetric(horizontal: 16),
        child: SvgPicture.asset(widget.prefix!,
          height: 24,
          width: 24,
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.onTertiaryContainer
          , BlendMode.srcIn),
        ),
      )
    ),
    );
  }
}
