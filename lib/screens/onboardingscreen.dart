
import 'package:evently/appstyles/appimages.dart';
import 'package:evently/models/dotindicator.dart';
import 'package:evently/models/onboardingdata.dart';
import 'package:evently/models/onboardingpage.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
final PageController _controller=PageController();
int currentPage=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:PageView.builder(onPageChanged: (index){
        setState(() {
          currentPage=index;
        });
      },
        itemCount:OnboardingPage.pages.length ,
        controller: _controller,
        itemBuilder: (context,index){
        final OnboardingData data=OnboardingPage.pages[index];
        return SingleChildScrollView(child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OnboardingPage(data:data)
            ,
              if (index == 0) ...[
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Language",
                        style: Theme.of(context).textTheme.titleLarge),
                    Image.asset(AppImages.languageSwitch, height: 30, width: 73),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Theme",
                        style: Theme.of(context).textTheme.titleLarge),
                    Image.asset(AppImages.themeSwitch, height: 30, width: 73),
                  ],
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 35,
                  width: 350,
                  child: ElevatedButton(
                    onPressed: () {
                      _controller.nextPage(duration: Duration(milliseconds: 200), curve: Curves.easeInOut);
                    },
                    child: const Text("Let’s Start"),
                  ),
                ),
          ],
          if (index != 0) ...[
          const SizedBox(height: 20),
          Container(
          child:
            Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween
          ,children: [
            ElevatedButton(onPressed: (){

              _controller.animateToPage(_controller.page!.toInt()-1,duration: Duration(milliseconds: 200,),curve: Curves.easeInOut);
            }, child: Icon(Icons.arrow_back_outlined,),
          ),
     ... List.generate(OnboardingPage.pages.length,(index)=>Dotindicator(isActive:index==currentPage)),
          ElevatedButton(onPressed: (){
            _controller.animateToPage(_controller.page!.toInt()+1,duration: Duration(milliseconds: 200,),curve: Curves.easeInOut);
          }, child: Icon(Icons.arrow_forward_outlined,)),
          ],
          )
          )
          ]
          ]
        )

        );

        },
      )
    );
  }
}
