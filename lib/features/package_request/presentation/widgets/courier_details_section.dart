import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CourierDetailsSection extends StatelessWidget {
  const CourierDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final username = user?.username ?? "";
    final rating = user?.rating ?? 0.0;

    return Row(
      children: [
        CircleAvatar(
          radius: 28.r,
          backgroundColor: AppColors.lightCyan,
          child: Text(
            _initials(username),
            style: context.textTheme.displayMedium?.copyWith(
              color: context.colorScheme.primaryFixed,
            ),
          ),
        ),
        8.w.boxW,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              username,
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colorScheme.onPrimary,
              ),
            ),
            2.h.boxH,
            Text(
              user!.totalDeliveries.toString(),
                style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.secondaryFixed,
              ),
            ),
            8.h.boxH,
            Row(
              children: [
                StarRating(rating: rating.dg, size: 15, allowHalfRating: true),
                8.w.boxW,
                Text(
                  rating.toString(),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.secondaryFixed,
                  ),
                ),
              ],
            ),
          ],
        ),
        Spacer(),
        Container(
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: context.secondaryContainer,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Center(
            child: SvgPicture.asset(
              Assets.iconsMotorcycle,
              colorFilter: ColorFilter.mode(
                context.colorScheme.secondary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _initials(String name) {
    final parts = name.split(" ");
    if (parts.length < 2) return parts.first.substring(0, 1).toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

// ListTile(
//       leading: const ListTileLeadingSection(),
//       title: const ListTileTitleSection(),
//       trailing: const ListTileTrailingSection(),
//     );
