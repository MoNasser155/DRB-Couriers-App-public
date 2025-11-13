import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_button.dart';
import 'package:courier_app/features/home_view/presentations/widgets/packages_devider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(vertical: 12, horizontal: 20),
      width: double.infinity.w,
      height: 165.h,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4),
        color: AppColors.darkScaffoldBackgroundColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    'Electronics/Gadgets',
                    style: AppTextStyles.avenir14Medium.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Text(
                    'Receipient: Paul Pogba',
                    style: AppTextStyles.avenir12Regular,
                  ),
                ],
              ),
              Text('completed', style: AppTextStyles.avenir10Regular),
            ],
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
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(child: SvgPicture.asset(Assets.iconsMotorcycle)),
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
                  Text(
                    'Maryland bustop, Anthony Ikeja',
                    style: AppTextStyles.avenir12Regular,
                  ),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomeButton(
                onPressed: () {},
                text: "Reject",
                backgroundColor: AppColors.darkGray,
                textColor: AppColors.primaryColor,
              ),
              CustomeButton(
                onPressed: () {},
                text: "Accept",
                backgroundColor: AppColors.primaryColor,
                textColor: AppColors.white,
              ),
            ],
          ),
          Spacer(flex: 3),
          PackagesDevider(),
        ],
      ),
    );
  }
}
