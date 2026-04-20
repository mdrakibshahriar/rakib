import 'package:flutter/material.dart';
import 'package:rakib/components/app_image.dart';
import 'package:rakib/components/constants/home_text.dart';
import 'package:rakib/components/text_box.dart';
import 'package:rakib/components/themes/custom_text_style.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen"),),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white60
                ),
                child: Column(
                  children: [
                    Container(
                      width: 310,
                      height: 310,
                      decoration: BoxDecoration(
                      border: BoxBorder.all(color: Colors.black12)
                      ),
                      child: Image.asset(AppImage.profileImage,height: 300,width: 300,),
                    ),
                    Text(HomeText.home_about_me,style: CustomTextStyle.homeText,)
                  ],

                ),
              ),
            ),
            Divider(color: Colors.black26,),
            Text("Skills",style: CustomTextStyle.labelText,),
            Column(
              children: [
                Text("Programming",style: CustomTextStyle.labelTextSmall),
                Row(
                  spacing: 15,
                  children: [
                    CustomTextBox(title: "Dart"),
                    CustomTextBox(title: "JavaScript"),
                    CustomTextBox(title: "C/C++"),
                    CustomTextBox(title: "Python"),
                  ],
                )
              ],
            ),
            Column(
              children: [
                Text("Framework",style: CustomTextStyle.labelTextSmall),
                Row(
                  spacing: 15,
                  children: [
                    CustomTextBox(title: "Flutter"),
                    CustomTextBox(title: "Node.js"),
                    CustomTextBox(title: "Express.js")
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
