import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/constants/app_values.dart';
import '../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';
import '../../../../../core/widgets/choose_image_source_sheet.dart';
import '../../../../../core/widgets/dashed_container.dart';

class SignUpUploadImageHolder extends StatelessWidget {
  const SignUpUploadImageHolder({super.key, required this.title, this.onTap});
  final String title;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (context) {
            return ChooseImageSourceSheet();
          },
        );
      },
      child: DashedBorderContainer(
        child: Center(
          child: Column(
            spacing: AppSpacing.v8,
            children: [
              verticalSpace(12),
              SvgPicture.asset(Assets.iconsUpladImage),
              Text(
                title,
                style: AppTextStyles.avenir14Regular.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
              verticalSpace(12),
            ],
          ),
        ),
      ),
    );
  }
}
