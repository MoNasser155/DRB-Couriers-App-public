import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/widgets/app_text_button.dart';

class EditDocumentBody extends StatelessWidget {
  const EditDocumentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.v12,
        children: [
          verticalSpace(0),
          Text(
            'profile.document_visible_instruction'.tr(),
            style: context.textTheme.labelMedium!.copyWith(
              color: context.colorScheme.onPrimary,
            ),
          ),
          Text(
            'profile.take_photo'.tr(),
            style: context.textTheme.labelMedium!.copyWith(
              color: context.colorScheme.onPrimary,
            ),
          ),
          Text(
            'profile.upload_photo'.tr(),
            style: context.textTheme.labelMedium!.copyWith(
              color: context.colorScheme.onPrimary,
            ),
          ),
          verticalSpace(70),

          Center(child: SvgPicture.asset(Assets.imagesIdCard)),
          verticalSpace(70),
          Center(
            child: AppTextButton(
              onPressed: () {},
              buttonText: 'profile.take_photo_button'.tr(),
            ),
          ),
        ],
      ),
    );
  }
}
