import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/profile/presentation/widgets/terms_section_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      appBar: CustomAppBar(title: 'Terms & Conditions', showBackButton: true),
      body: SingleChildScrollView(
        padding: context.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TermsSectionItem(
              number: 1,
              title: 'Acceptance of Terms',
              content:
                  'By using the DRB App, you agree to abide by these Terms and Conditions. If you do not agree, please discontinue using the app.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 2,
              title: 'Service Description',
              content:
                  'DRB serves as a digital platform that connects users with reliable shipping carriers and logistics providers. We provide shipment tracking, delivery estimates, and shipping rate comparisons.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 3,
              title: 'User Account Responsibility',
              content:
                  'You are solely responsible for maintaining the security of your account credentials and ensuring accurate shipping information.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 4,
              title: 'Ratings and Reviews',
              content:
                  'Users may leave reviews about their shipping experiences. DRB reserves the right to remove any reviews that are offensive, fraudulent, or violate our content policies.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 5,
              title: 'Modifications to Terms',
              content:
                  'We may update these Terms and Conditions from time to time. You will be notified of any major changes via the app or our website.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 6,
              title: 'Limitation of Liability',
              content:
                  'DRB shall not be liable for any direct or indirect damages arising from lost or delayed or damaged shipments handled by third party carriers.',
            ),
            verticalSpace(24),
            TermsSectionItem(
              number: 7,
              title: 'Contact and Support',
              content:
                  'For any inquiries, shipment issues, or technical support, please reach out to us via the "Contact Us" section in the app.',
            ),
            verticalSpace(20),
          ],
        ),
      ),
    );
  }
}
