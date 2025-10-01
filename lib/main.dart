import 'package:chat/core/di/service_locator.dart';
import 'package:chat/core/resuorces/app_theme.dart';
import 'package:chat/core/widget/home_screen.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_screen/register.dart';
import 'package:chat/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'feature/home_auth/preisintaion/auth_cubit/auth_cubit.dart';
import 'feature/home_auth/preisintaion/auth_screen/login.dart';

Future<void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

//injctable
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) =>serviceLocator.get<AuthCubit>() ,
    child:   MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          LogIn.routeName: (context) => LogIn(),
          Register.routeName: (context) => Register(),
          HomeScreen.routeName: (context) => HomeScreen(),
        },
        initialRoute: LogIn.routeName,
        theme: AppTheme.themelight,
      )
    );

  }
}
