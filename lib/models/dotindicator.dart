import 'package:evently/appstyles/appcolors.dart';
import 'package:flutter/material.dart';

class Dotindicator extends StatelessWidget {
  bool isActive;
   Dotindicator({super.key,required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(duration: Duration(milliseconds: 200),decoration: BoxDecoration(
      color: isActive?AppColors.purple:AppColors.black,
      borderRadius: BorderRadius.circular(20),
    ),
        height: 8,
      width: isActive ?24:8,
    );
  }
}
