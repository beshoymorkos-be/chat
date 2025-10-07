import 'package:chat/core/resuorces/vaildations.dart';
import 'package:chat/core/widget/defult_text.dart';
import 'package:chat/feature/room/preisintiation/room_screen/home_screen.dart';
import 'package:chat/feature/home_auth/data/models/user_model.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_screen/register.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/resuorces/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../auth_cubit/auth_cubit.dart';
import '../auth_cubit/auth_state.dart';
class LogIn extends StatefulWidget {
  static const routeName='login';
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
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
              if (state is LoadingLogin){
                UiUtils.showLoading(context);
              }else if(state is ErrorLogin){
                UiUtils.hideLoading(context);
                UiUtils.showMessage(state.message);
              }else if(state is LoadedLogin){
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

                    children: [
                      Text('Welcome back!',style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold
                      ),),

                      const SizedBox(height: 6,),
                      DefultText(hintText: 'enter your email',
                          controller: _emailCtrl,
                          label: 'Email',
                      validator:(value)=>ValidatorsAuth.email(value) ,
                      ),
                      const SizedBox(height: 20,),
                      DefultText(hintText: 'enter your password',
                          isPassword: true,
                          controller: _passwordCtrl,
                          validator: (value)=>ValidatorsAuth.password(value),
                          label: 'Passowrd'),
                      const SizedBox(height:12 ,),
                     Align(
                       alignment: Alignment.topRight,
                       child: const Text('Forget Passwored?',style: TextStyle(
                         color: Colors.black54,
                       ),),
                     ),
                      const SizedBox(height: 10,),
                      InkWell(

                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            final uid=FirebaseAuth.instance.currentUser!.uid;
                            context.read<AuthCubit>().login(UserModel(id: uid,
                                email: _emailCtrl.text,
                                password:_passwordCtrl.text
                            )
                            );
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
                              Text('LogIn',style: TextStyle(
                                  fontSize: 16,color: Colors.white),),
                              Text('->',style:  TextStyle(
                                  fontSize: 20,color: Colors.white),)
                            ],
                          ),
                        ),
                      ),
                         const SizedBox(height: 10,),

                             InkWell(
                              onTap: (){
                                Navigator.of(context).pushNamed(Register.routeName);
                              },
                              child: Text('creat account!',style: TextStyle(
                               fontSize: 18,
                               color: Colors.black54
                                                ),
                                              ),

                          )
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
