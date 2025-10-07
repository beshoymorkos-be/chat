import 'package:flutter/material.dart';

import '../resuorces/app_theme.dart';


class DefultText extends StatefulWidget {
  const DefultText(

      {super.key
        , this.isPassword=false,
        this.validator,
        required this.hintText,
        this.controller,
        required this.label,
        this.onTap,
        this.textInputAction,});
  final bool isPassword;
  final String label;
  final String hintText;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final void Function()? onTap;
  final TextEditingController? controller;

  @override
  State<DefultText> createState() => _DefultTextFiledState();
}

class _DefultTextFiledState extends State<DefultText> {
  bool isOb=true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,style: Theme.of(context).textTheme.titleMedium,),
        SizedBox(height: 5,),
        Container(
          child: TextFormField(
            style: TextStyle(color: Colors.black),
            controller:widget.controller ,
            onTap: widget.onTap,
            obscureText: widget.isPassword ? isOb:false,
            textInputAction:widget.textInputAction ,
            validator:widget.validator ,
            decoration: InputDecoration(
              hintStyle: TextStyle(color:Colors.black54),
              filled: true,
              fillColor: AppTheme.white,
              border:
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                  color: AppTheme.white,
                  width: 2,
                ),
              ),
              suffixIcon:widget.isPassword? IconButton(onPressed: (){
                setState(() {
                  isOb=!isOb;
                });
              }, icon:Icon(
                  isOb ?
                  Icons.visibility_outlined:Icons.visibility_off_outlined),color: Colors.black54,
              ):null,

              hintText: widget.hintText,
            ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ],
    );
  }
}
