import 'package:evently/appstyles/appimages.dart';
import 'package:evently/appstyles/approute.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds:2),(){
      Navigator.push(context, AppRoute.onboarding);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Image.asset(AppImages.logo,fit: BoxFit.fitHeight,)

    ); 
  }
}
