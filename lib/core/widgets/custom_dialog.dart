import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_values.dart';
import '../helpers/base_extensions/context/padding.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Color? confirmColor;
  final IconData? icon;
  final Color? iconColor;
  final bool isDanger;

  const CustomDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmText,
    this.cancelText,
    this.onConfirm,
    this.onCancel,
    this.confirmColor,
    this.icon,
    this.iconColor,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final effectiveConfirmColor =
        confirmColor ?? (isDanger ? colorScheme.error : colorScheme.primary);
    final effectiveIconColor = iconColor ?? effectiveConfirmColor;

    return Dialog(
      shape: theme.dialogTheme.shape,
      elevation: theme.dialogTheme.elevation ?? 8,
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: theme.dialogTheme.backgroundColor ?? colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadius.kRadius16),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context, effectiveConfirmColor, effectiveIconColor),

            Padding(
              padding: context.symmetric(horizontal: 24.w, vertical: 20.h),
              child: Column(
                children: [
                  Text(
                    title,
                    style: theme.dialogTheme.titleTextStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    message,
                    style: theme.dialogTheme.contentTextStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24.h),
                  _buildActionButtons(context, effectiveConfirmColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    Color confirmColor,
    Color iconColor,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            confirmColor.withValues(alpha: 0.1),
            confirmColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.kRadius16),
          topRight: Radius.circular(AppRadius.kRadius16),
        ),
      ),
      child: Center(
        child: Container(
          width: 64.w,
          height: 64.h,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon ??
                (isDanger
                    ? Icons.warning_amber_rounded
                    : Icons.info_outline_rounded),
            size: 36.sp,
            color: iconColor,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, Color confirmColor) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              context.pop();
              onCancel?.call();
            },
            child: Text(cancelText ?? 'Cancel'),
          ),
        ),
        12.w.boxW,

        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
            ).merge(Theme.of(context).elevatedButtonTheme.style),
            onPressed: () {
              Navigator.of(context).pop(true);
              onConfirm?.call();
            },
            child: Text(confirmText ?? 'Confirm'),
          ),
        ),
      ],
    );
  }

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    Color? confirmColor,
    IconData? icon,
    Color? iconColor,
    bool isDanger = false,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      
      builder:
          (context) => CustomDialog(
            title: title,
            message: message,
            confirmText: confirmText,
            cancelText: cancelText,
            onConfirm: onConfirm,
            onCancel: onCancel,
            confirmColor: confirmColor,
            icon: icon,
            iconColor: iconColor,
            isDanger: isDanger,
          ),
    );
  }
}
