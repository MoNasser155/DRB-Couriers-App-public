import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../auth/data/models/user_model.dart';
import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  final UserModel user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final nameParts = user.username?.split(' ') ?? ['courier'];
    final firstName = nameParts.first;
    final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

    return Column(
      children: [
        ProfileAvatar(firstName: firstName, lastName: lastName),
        12.h.boxH,
        Text(
          user.username ?? 'profile.guest_courier'.tr(),
          style: context.textTheme.headlineLarge!.copyWith(
            color: context.colorScheme.secondary,
          ),
        ),
        5.h.boxH,
        Text(
          user.email ?? 'profile.no_email_available'.tr(),
          style: context.textTheme.titleMedium!.copyWith(
            color: context.colorScheme.secondaryFixed,
          ),
        ),
        15.h.boxH,
      ],
    );
  }
}
