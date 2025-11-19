import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/profile/presentation/support/presentation/widgets/socail_icon.dart';
import 'package:courier_app/features/profile/presentation/support/presentation/widgets/support_option_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/helpers/base_extensions/context/theme_extensions.dart';
import '../../../../../../core/helpers/utils.dart';
import 'faq_item.dart';

class SupportBody extends StatelessWidget {
  const SupportBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How can we help you?',
              style: context.textTheme.displayLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontSize: 22.sp,
              ),
            ),
            8.h.boxH,
            Text(
              'Get in touch with our support team',
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.secondaryFixed,
              ),
            ),
            25.h.boxH,
            Text(
              'Contact Us',
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            12.h.boxH,

            SupportOptionCard(
              icon: Icons.email_outlined,
              title: 'Email Support',
              subtitle: 'support@courierapp.com',
              description: 'We\'ll respond within 24 hours',
              onTap: () {
                UrlMethods.openEmail(
                  email: 'support@courierapp.com',
                  subject: 'Ask for help',
                  context: context,
                );
              },
            ),
            12.h.boxH,

            SupportOptionCard(
              icon: Icons.phone_outlined,
              title: 'Phone Support',
              subtitle: '+1 (234) 567-890',
              description: 'Available Mon-Fri, 9AM-6PM',
              onTap: () {
                UrlMethods.openPhone(url: '01234567890', context: context);
              },
            ),
            12.h.boxH,

            SupportOptionCard(
              icon: Icons.support_agent,
              title: 'Support Tickets',
              subtitle: 'View & create tickets',
              description: 'Track your support requests',
              onTap: () {
                context.pushNamed(Routes.sendTicket);
              },
            ),
            32.h.boxH,

            Text(
              'Frequently Asked Questions',
              style: AppTextStyles.avenir18Medium.copyWith(
                color: AppColors.white,
                fontSize: 18.sp,
              ),
            ),
            12.h.boxH,
            FaqItem(
              question: 'How do I update my profile?',
              answer:
                  'Go to Profile > Edit Profile to update your personal information, vehicle details, and contact information.',
            ),
            FaqItem(
              question: 'How do I track my earnings?',
              answer:
                  'Navigate to Earnings & Performance section to view detailed analytics of your earnings, completed orders, and performance metrics.',
            ),

            FaqItem(
              question: 'What payment methods are supported?',
              answer:
                  'We support Cash on Delivery and Visa/Mastercard payments. You can manage your payment methods in the Payment section.',
            ),
            FaqItem(
              question: 'How do I upload required documents?',
              answer:
                  'Go to Documents section in your profile to upload and manage all required documents like ID, driver\'s license, and vehicle registration.',
            ),

            12.h.boxH,

            Center(
              child: Text('Follow Us', style: context.textTheme.headlineMedium),
            ),
            16.h.boxH,

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10.w,

              children: [
                SocialIcon(
                  icon: Icons.facebook,
                  onTap: () {
                    // UrlMethods.openUrl(
                    //   url: 'https://www.facebook.com/CourierApp',
                    //   context: context,
                    // );
                  },
                ),
                SocialIcon(
                  icon: Icons.telegram,
                  onTap: () {
                    // UrlMethods.openUrl(
                    //   url: 'https://t.me/CourierApp',
                    //   context: context,
                    // );
                  },
                ),
              ],
            ),
            20.h.boxH,
            Center(
              child: Text(
                'App Version 1.0.0',
                style: context.textTheme.bodyMedium!.copyWith(
                  color: context.colorScheme.secondaryFixed,
                ),
              ),
            ),
            10.h.boxH,
          ],
        ),
      ),
    );
  }
}
