import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const routeName='home';
  const HomeScreen({super.key});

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
      child: Scaffold(),
    );
  }

}
