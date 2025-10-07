import 'package:chat/core/resuorces/vaildations.dart';
import 'package:chat/core/widget/defult_text.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/resuorces/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../room/preisintiation/room_screen/home_screen.dart';
import '../auth_cubit/auth_cubit.dart';
import '../auth_cubit/auth_state.dart';
class Register extends StatefulWidget {
  static const routeName='register';
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/background.png')
          )
      ),
      child: Form(
        key: _formKey,
        child:BlocListener<AuthCubit, AuthState>(

            listener: (context, state) {
              if (state is LoadingRegister){
                UiUtils.showLoading(context);
              }else if(state is ErrorRegister){
                UiUtils.hideLoading(context);
                UiUtils.showMessage(state.message);
              }else if(state is LoadedRegister){
                UiUtils.hideLoading(context);
                Navigator.of(context).pushNamed(HomeScreen.routeName);
              }

            },
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.center,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Welcome back!',style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold
                      ),),
                      const SizedBox(height: 6,),
                      DefultText(hintText: 'enter your name',
                        controller: _nameCtrl,
                        label: 'Name',
                      ),
                      const SizedBox(height: 6,),
                      DefultText(hintText: 'enter your email',
                        controller: _emailCtrl,
                        label: 'Email',
                        validator:(value)=>ValidatorsAuth.email(value) ,
                      ),
                      const SizedBox(height: 20,),
                      DefultText(hintText: 'enter your password',
                          controller: _passwordCtrl,
                          isPassword: true,
                          validator: (value)=>ValidatorsAuth.password(value),
                          label: 'Passowrd'),
                      const SizedBox(height:12 ,),
                      const Text('Forget Passwored?',style: TextStyle(
                          color: Colors.black54
                      ),),
                      const SizedBox(height: 10,),

                         InkWell(
                          onTap: (){

                            if(_formKey.currentState!.validate()){
                              context.read<AuthCubit>().register(UserModel(
                                name: _nameCtrl.text,
                                  id: '',
                                  email: _emailCtrl.text,
                                  password: _passwordCtrl.text));
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 30),
                            height: 50,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color:AppTheme.primary
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('creat account',style: TextStyle(
                                    fontSize: 16,color: Colors.white),),
                                Text('->',style:  TextStyle(
                                    fontSize: 20,color: Colors.white),)
                              ],
                            ),
                          ),
                        ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

    );
  }
}
