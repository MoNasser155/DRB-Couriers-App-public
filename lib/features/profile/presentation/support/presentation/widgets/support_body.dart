import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/profile/presentation/support/presentation/widgets/socail_icon.dart';
import 'package:courier_app/features/profile/presentation/support/presentation/widgets/support_option_card.dart';
import 'package:easy_localization/easy_localization.dart';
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
              'profile.how_can_we_help'.tr(),
              style: context.textTheme.displayLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontSize: 22.sp,
              ),
            ),
            8.h.boxH,
            Text(
              'profile.get_in_touch'.tr(),
              style: context.textTheme.bodyMedium,
            ),
            25.h.boxH,
            Text(
              'profile.contact_us'.tr(),
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            12.h.boxH,

            SupportOptionCard(
              icon: Icons.email_outlined,
              title: 'profile.email_support'.tr(),
              subtitle: 'profile.email_address'.tr(),
              description: 'profile.email_response_time'.tr(),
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
              title: 'profile.phone_support'.tr(),
              subtitle: 'profile.phone_number_support'.tr(),
              description: 'profile.phone_availability'.tr(),
              onTap: () {
                UrlMethods.openPhone(url: '01234567890', context: context);
              },
            ),
            12.h.boxH,

            SupportOptionCard(
              icon: Icons.support_agent,
              title: 'profile.support_tickets'.tr(),
              subtitle: 'profile.support_tickets_subtitle'.tr(),
              description: 'profile.support_tickets_description'.tr(),
              onTap: () {
                context.pushNamed(Routes.sendTicket);
              },
            ),
            32.h.boxH,

            Text(
              'profile.frequently_asked_questions'.tr(),
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.onSurface,
                fontSize: 18.sp,
              ),
            ),
            12.h.boxH,
            FaqItem(
              question: 'profile.faq_update_profile_q'.tr(),
              answer: 'profile.faq_update_profile_a'.tr(),
            ),
            FaqItem(
              question: 'profile.faq_track_earnings_q'.tr(),
              answer: 'profile.faq_track_earnings_a'.tr(),
            ),

            FaqItem(
              question: 'profile.faq_payment_methods_q'.tr(),
              answer: 'profile.faq_payment_methods_a'.tr(),
            ),
            FaqItem(
              question: 'profile.faq_upload_documents_q'.tr(),
              answer: 'profile.faq_upload_documents_a'.tr(),
            ),

            12.h.boxH,

            Center(
              child: Text(
                'profile.follow_us'.tr(),
                style: context.textTheme.headlineMedium,
              ),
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
                'profile.app_version'.tr(),
                style: context.textTheme.bodyMedium,
              ),
            ),
            10.h.boxH,
          ],
        ),
      ),
    );
  }
}
