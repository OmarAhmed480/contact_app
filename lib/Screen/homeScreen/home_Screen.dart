
import 'package:contact_app/Screen/homeScreen/widget/ContactCard.dart';
import 'package:contact_app/Screen/homeScreen/widget/HomeFloatingButtons.dart';
import 'package:contact_app/Screen/homeScreen/widget/bottomNavBarScreen.dart';
import 'package:contact_app/model/ContactModel.dart';
import 'package:contact_app/utils/app_String.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: HomeFloatingButtons(
        onDeleteAll: () {
          setState(() {
            ContactModel.contacts.clear();
          });
        },
        onAdd: () {
          bottomNavBarScreen();

        },
      ),
      backgroundColor: AppColors.darkSlateBlue,
      appBar: AppBar(
        backgroundColor: AppColors.darkSlateBlue,
        title: Image.asset(AppAssets.logoRoute, fit: BoxFit.fill),
      ),
      body:ContactModel.contacts.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppAssets.animations, fit: BoxFit.fill),
                Text(AppString.addedHere, style: AppStyle.white18Medium),
              ],
            )
          : GridView.builder(
              itemCount: ContactModel.contacts.length,
              itemBuilder: (context, index) => ContactCard(
                imagePath:ContactModel.contacts[index].imagePath,
                name:ContactModel.contacts[index].name,
                email: ContactModel.contacts[index].email,
                phone: ContactModel.contacts[index].phone,
                onDelete: () {
                    ContactModel.contacts.remove(
                      ContactModel.contacts[index],
                    );
                    setState(() {});
                },),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
                childAspectRatio: 0.62,
              ),
            ),
    );
  }
  void bottomNavBarScreen() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: BottomNavBarScreen(),
      ),
    );
    setState(() {});
  }
}
