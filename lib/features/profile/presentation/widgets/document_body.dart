import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_assets.dart';
import 'document_iteam.dart';

class DocumentsBody extends StatelessWidget {
  const DocumentsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Column(
        children: [
          DocumentItem(
            icon: Assets.iconsIdCard1,
            title: 'ID Card',
            isVerified: true,
            onTap: () {},
          ),
          16.h.boxH,
          DocumentItem(
            icon: Assets.iconsIdCard2,
            title: 'Driver License',
            isVerified: false,
            onTap: () {},
          ),
          16.h.boxH,
          DocumentItem(
            icon: Assets.iconsTaxDocumentIcon,
            title: 'Tax Number',
            onTap: () {},
            isVerified: false,
          ),
        ],
      ),
    );
  }
}
