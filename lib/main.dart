import 'package:chat/core/di/service_locator.dart';
import 'package:chat/core/resuorces/app_theme.dart';
import 'package:chat/feature/chat/presintiation/chat_screen/chat_screen.dart';
import 'package:chat/feature/chat/presintiation/cubit/chat_cubit.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_cubit.dart';
import 'package:chat/feature/room/preisintiation/room_screen/creat_new_room.dart';
import 'package:chat/feature/room/preisintiation/room_screen/home_screen.dart';
import 'package:chat/feature/home_auth/preisintaion/auth_screen/register.dart';
import 'package:chat/feature/chat/presintiation/chat_screen/join_room.dart';
import 'package:chat/feature/room/preisintiation/room_screen/search_room.dart';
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
    return MultiBlocProvider(providers: [
        BlocProvider(create: (_) =>serviceLocator.get<AuthCubit>()),
        BlocProvider(create: (_) =>serviceLocator.get<RoomCubit>()),
        BlocProvider(create: (_) =>serviceLocator.get<ChatCubit>()),

    ] ,

    child:   MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          LogIn.routeName: (context) => LogIn(),
          Register.routeName: (context) => Register(),
          HomeScreen.routeName: (context) => HomeScreen(),
          CreatNewRoom.routeName:(context)=>CreatNewRoom(),
          JoinRoom.routeName:(context)=>JoinRoom(),
          SearchRoom.routeName:(context)=>SearchRoom(),
          ChatScreen.routeName:(context)=>ChatScreen()
        },
        initialRoute: LogIn.routeName,
        theme: AppTheme.themelight,
      )
    );

  }
}
