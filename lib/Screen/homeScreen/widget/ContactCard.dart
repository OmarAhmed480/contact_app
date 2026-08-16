
import 'dart:io';

import 'package:contact_app/Screen/homeScreen/widget/GeneralElevatedButton.dart';
import 'package:contact_app/utils/app_assets.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:contact_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContactCard extends StatelessWidget {
  final File ?imagePath;
  final String name;
  final String email;
  final String phone;
  final VoidCallback onDelete;

  const ContactCard({
    super.key,
    this.imagePath,
    required this.name,
    required this.email,
    required this.phone,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 286.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20.r),
                ),
                child: imagePath == null
                    ? Image.asset(
                  AppAssets.photo,
                  width: double.infinity,
                  height: 160.h,
                  fit: BoxFit.fill,
                )
                    : Image.file(
                  imagePath!,
                  width: double.infinity,
                  height: 160.h,
                  fit: BoxFit.fill,
                ),
              ),
              Container(
                margin: REdgeInsets.symmetric(
                  vertical: 8.h,
                  horizontal: 7.w,
                ),
                height: 33.h,
                width: 84.w,
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    name,
                    style: AppStyle.white16Medium.copyWith(
                      fontSize: 14,
                      color: AppColors.darkSlateBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          contactInfo(
            image: AppAssets.exclude,
            text: email,
          ),
          SizedBox(height: 5.h),
          contactInfo(
            text: phone,
            image: AppAssets.iconPhone,
          ),
          SizedBox(height: 10.h),
          GeneralElevatedButton(
            height: 35.h,
            width: 161.w,
            backgroundColor: Colors.red,
            onPressed: onDelete,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(
                  Icons.delete,
                  size: 20,
                  color: Colors.white,
                ),
                Text(
                  "Delete",
                  style: AppStyle.white16Medium.copyWith(
                    color: AppColors.white,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget contactInfo({required String text, required String image}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image.asset(image, fit: BoxFit.fill, width: 20),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              text,
              style: AppStyle.white16Medium.copyWith(
                color: AppColors.darkSlateBlue,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}