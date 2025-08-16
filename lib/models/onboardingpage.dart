import 'package:evently/appstyles/appimages.dart';
import 'package:evently/models/onboardingdata.dart';
import 'package:flutter/material.dart';

class OnboardingPage extends StatelessWidget {
  OnboardingData data;
   OnboardingPage({super.key,required this.data});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(child:
    Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Image.asset(AppImages.evently,height: 50,width: 159,),
          SizedBox(height: 28,),
          Image.asset(data.image),
          SizedBox(height: 28,),
          Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(data.title,style:Theme.of(context).textTheme.titleLarge,),
            ],
          ),
          SizedBox(height: 28,),
          Text(data.description,style:Theme.of(context).textTheme.labelMedium),

        ],
      ),
    ),
    );
  }
  static List<OnboardingData> pages=[
    OnboardingData(image: AppImages.beingCreative, title: "Personalize Your Experience",
        description: "Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style."),

    OnboardingData(image: AppImages.hotTrending, title: "Find Events That Inspire You",
        description: "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you."),

    OnboardingData(image: AppImages.managerDesk, title: "Effortless Event Planning",
        description: "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests."),

    OnboardingData(image: AppImages.beingCreative2, title: "Connect with Friends & Share Moments",
        description: "Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories."),
  ];
}
