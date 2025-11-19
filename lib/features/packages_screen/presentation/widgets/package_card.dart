import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_button.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PackageCard extends StatelessWidget {
  const PackageCard({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final dropOffAddress =
        packageEntity.dropOffLocation['address'] ?? 'No Address';
    final dropOffCity = packageEntity.dropOffLocation['city'] ?? '';

    return Padding(
      padding: context.only(bottom: 12.h),
      child: GestureDetector(
        onTap:
            () => Navigator.pushNamed(
              context,
              Routes.packageRequestScreen,
              arguments: packageEntity, // Pass the selected package
            ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              packageEntity.packageContent.isNotEmpty
                  ? packageEntity.packageContent
                  : "No Item",
              style: AppTextStyles.avenir14Medium.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Text(
                packageEntity.status,
                style: AppTextStyles.avenir10Regular,
              ),
            ),

            Text(
              "Recipient: ${packageEntity.recipientInfo.name}",
              style: AppTextStyles.avenir12Regular,
            ),
            8.h.boxH,
            Row(
              children: [
                Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(Assets.iconsMotorcycle),
                  ),
                ),
                8.w.boxW,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(Assets.iconsLocation),
                        8.w.boxW,
                        Text('Drop off', style: AppTextStyles.avenir10Light),
                      ],
                    ),
                    8.h.boxH,
                    Text(
                      "$dropOffAddress, $dropOffCity",
                      style: AppTextStyles.avenir12Regular,
                    ),
                  ],
                ),
              ],
            ),
            12.h.boxH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomeButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  text: "Reject",
                  backgroundColor: AppColors.darkGray,
                  textColor: AppColors.primaryColor,
                ),
                CustomeButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      Routes.packageRequestScreen,
                      arguments: packageEntity, // Pass the selected package
                    );
                  },
                  text: "Accept",
                  backgroundColor: AppColors.primaryColor,
                  textColor: AppColors.white,
                ),
              ],
            ),

            //Spacer(flex: 3),
            // PackagesDevider(),
          ],
        ),
      ),
    );
  }
}
