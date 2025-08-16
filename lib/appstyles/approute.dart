import 'package:evently/screens/loginscreen.dart';
import 'package:evently/screens/onboardingscreen.dart';
import 'package:flutter/material.dart';

abstract final class AppRoute{

  static Route get login{
    return MaterialPageRoute(builder:(context)=>const LoginScreen());
  }

  static Route get onboarding{
    return MaterialPageRoute(builder:(context)=>const OnboardingScreen());
  }
}