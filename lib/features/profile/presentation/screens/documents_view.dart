import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/document_body.dart';

class DocumentsView extends StatelessWidget {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColors.grey300,
            size: 20.sp,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Documents',
          style: AppTextStyles.avenir14Bold.copyWith(color: AppColors.grey300),
        ),
        backgroundColor: AppColors.darkScaffoldBackgroundColor,
      ),
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: DocumentsBody(),
    );
  }
}
