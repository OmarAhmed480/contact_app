import 'dart:io';
import 'package:contact_app/Screen/homeScreen/widget/GeneralElevatedButton.dart';
import 'package:contact_app/Screen/homeScreen/widget/contactInfoRow.dart';
import 'package:contact_app/Screen/homeScreen/widget/custom_text_field.dart';
import 'package:contact_app/function/imagePickerutils.dart';
import 'package:contact_app/model/ContactModel.dart';
import 'package:contact_app/utils/app_String.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_style.dart';
import 'package:contact_app/utils/app_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavBarScreen extends StatefulWidget {
  BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailComController = TextEditingController();
  TextEditingController userPhoneController = TextEditingController();
  File? pickedImage;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    userNameController.dispose();
    emailComController.dispose();
    userPhoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      height: 520.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.darkSlateBlue,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40.r)),
      ),
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                ContactInfoRow(
                  pickedImage: pickedImage,
                  onPickImage: () async {
                    File? tempImage = await ImagePickerUtils.galleryPicker();
                    if (tempImage != null) {
                      setState(() {
                        pickedImage = tempImage;
                      });
                    }
                  },
                  userNameController: userNameController,
                  emailComController: emailComController,
                  userPhoneController: userPhoneController,
                  nameValidator: (text) => AppValidators.validateName(text),
                  emailValidator: (text) => AppValidators.validateEmail(text),
                  phoneValidator: (text) =>
                      AppValidators.validatePhoneNumber(text),
                ),
                CustomTextField(
                  keyboardType: TextInputType.name,
                  hintStyle: AppStyle.white16Medium,
                  validator: (text) => AppValidators.validateName(text),
                  fillColor: Colors.transparent,
                  radius: 16.r,
                  borderSideColor: AppColors.white,
                  hintText: AppString.userName2,
                  controller: userNameController,
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  keyboardType: TextInputType.emailAddress,
                  validator: (text) => AppValidators.validateEmail(text),
                  hintStyle: AppStyle.white16Medium,
                  fillColor: Colors.transparent,
                  controller: emailComController,
                  hintText: AppString.emailCom,
                  radius: 16.r,
                  borderSideColor: AppColors.white,
                ),
                SizedBox(height: 10.h),
                CustomTextField(
                  keyboardType: TextInputType.phone,
                  hintStyle: AppStyle.white16Medium,
                  validator: (text) => AppValidators.validatePhoneNumber(text),
                  fillColor: Colors.transparent,
                  radius: 16.r,
                  borderSideColor: AppColors.white,
                  controller: userPhoneController,
                  hintText: AppString.number,
                ),
                SizedBox(height: 10.h),
                GeneralElevatedButton(
                  onPressed: () {
                    signIn();
                  },
                  radius: 16.r,
                  backgroundColor: AppColors.white,
                  height: 75.5.h,
                  width: 370.w,
                  child: Text(
                    AppString.enterUser,
                    style: AppStyle.darkSlateBlue20regular,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void signIn() {
    if (_formKey.currentState!.validate() == true) {
      FocusScope.of(context).unfocus();

      ContactModel.contacts.add(
        ContactModel(
          name: userNameController.text,
          phone: userPhoneController.text,
          email: emailComController.text,
          imagePath: pickedImage,
        ),
      );

      Navigator.pop(context);
    }
  }
}
