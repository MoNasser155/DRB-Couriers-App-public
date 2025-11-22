import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/terms_section_item.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'profile.terms_conditions'.tr(),
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: context.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TermsSectionItem(
              number: 1,
              title: 'profile.terms_section_1_title'.tr(),
              content: 'profile.terms_section_1_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 2,
              title: 'profile.terms_section_2_title'.tr(),
              content: 'profile.terms_section_2_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 3,
              title: 'profile.terms_section_3_title'.tr(),
              content: 'profile.terms_section_3_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 4,
              title: 'profile.terms_section_4_title'.tr(),
              content: 'profile.terms_section_4_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 5,
              title: 'profile.terms_section_5_title'.tr(),
              content: 'profile.terms_section_5_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 6,
              title: 'profile.terms_section_6_title'.tr(),
              content: 'profile.terms_section_6_content'.tr(),
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 7,
              title: 'profile.terms_section_7_title'.tr(),
              content: 'profile.terms_section_7_content'.tr(),
            ),
            verticalSpace(20),
          ],
        ),
      ),
    );
  }
}
