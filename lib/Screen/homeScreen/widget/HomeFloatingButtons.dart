import 'package:contact_app/model/ContactModel.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeFloatingButtons extends StatelessWidget {
  final VoidCallback onDeleteAll;
  final VoidCallback onAdd;

  const HomeFloatingButtons({
    super.key,
    required this.onDeleteAll,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Visibility(
          visible: ContactModel.contacts.isNotEmpty,
          child: FloatingActionButton(
            onPressed: onDeleteAll,
            backgroundColor: Colors.red,
            child: Icon(
              Icons.delete,
              size: 30,
              color: AppColors.white,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Visibility(
          visible: ContactModel.contacts.length <= 6,
          child: FloatingActionButton(
            onPressed: onAdd,
            backgroundColor: AppColors.white,
            child: Icon(
              Icons.add,
              size: 30,
              color: AppColors.darkSlateBlue,
            ),
          ),
        ),
      ],
    );
  }
}