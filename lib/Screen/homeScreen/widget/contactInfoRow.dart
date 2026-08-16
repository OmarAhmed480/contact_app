import 'dart:io';

import 'package:contact_app/Screen/homeScreen/widget/custom_text_field.dart';
import 'package:contact_app/utils/app_String.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactInfoRow extends StatelessWidget {
  final File? pickedImage;
  final VoidCallback onPickImage;

  final TextEditingController userNameController;
  final TextEditingController emailComController;
  final TextEditingController userPhoneController;

  final String? Function(String?) nameValidator;
  final String? Function(String?) emailValidator;
  final String? Function(String?) phoneValidator;

  const ContactInfoRow({
    super.key,
    required this.pickedImage,
    required this.onPickImage,
    required this.userNameController,
    required this.emailComController,
    required this.userPhoneController,
    required this.nameValidator,
    required this.emailValidator,
    required this.phoneValidator,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onPickImage,
          child: Container(
            clipBehavior: Clip.antiAlias,
            margin: REdgeInsets.only(
              top: 18.h,
              left: 5.w,
            ),
            height: 146.h,
            width: 143.w,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.cream,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
              color: AppColors.darkSlateBlue,
            ),
            child: pickedImage == null
                ? Image.asset(
              AppAssets.photo,
              fit: BoxFit.fill,
            )
                : ClipRRect(
              clipBehavior: Clip.antiAlias,
              borderRadius: BorderRadius.circular(20.r),
              child: Image.file(
                pickedImage!,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),

        Expanded(
          child: Column(
            children: [
              CustomTextField(
                keyboardType: TextInputType.name,
                hintStyle: AppStyle.white16Medium,
                validator: nameValidator,
                fillColor: AppColors.darkSlateBlue,
                controller: userNameController,
                hintText: AppString.userName,
              ),

              Divider(
                color: AppColors.white,
                endIndent: 30.w,
                indent: 8.w,
              ),

              CustomTextField(
                hintStyle: AppStyle.white16Medium,
                keyboardType: TextInputType.emailAddress,
                validator: emailValidator,
                fillColor: AppColors.darkSlateBlue,
                controller: emailComController,
                hintText: AppString.emailCom,
              ),

              Divider(
                color: AppColors.white,
                endIndent: 30.w,
                indent: 8.w,
              ),

              CustomTextField(
                keyboardType: TextInputType.phone,
                hintStyle: AppStyle.white16Medium,
                validator: phoneValidator,
                fillColor: AppColors.darkSlateBlue,
                controller: userPhoneController,
                hintText: AppString.number,
              ),
            ],
          ),
        ),
      ],
    );
  }
}