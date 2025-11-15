import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_method_card.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_option_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'add_payment_card.dart';

class PaymentBody extends StatefulWidget {
  const PaymentBody({super.key});

  @override
  State<PaymentBody> createState() => _PaymentBodyState();
}

class _PaymentBodyState extends State<PaymentBody> {
  int selectedPaymentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.all(24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(title: 'Saved methods'),
            12.h.boxH,

            PaymentMethodCard(
              icon: Icons.credit_card,
              title: 'Visa **** 4242',
              subtitle: 'Expires 08/26',
              selected: selectedPaymentIndex == 0,
              onTap: () {
                setState(() => selectedPaymentIndex = 0);
              },
            ),
            12.h.boxH,

            PaymentMethodCard(
              icon: Icons.credit_card,
              title: 'Mastercard **** 9341',
              subtitle: 'Expires 05/25',
              selected: selectedPaymentIndex == 1,
              onTap: () {
                setState(() => selectedPaymentIndex = 1);
              },
            ),
            12.h.boxH,

            AddPaymentCard(),

            24.h.boxH,

            SectionTitle(title: 'Other options'),
            12.h.boxH,

            PaymentOptionTile(
              icon: Icons.account_balance_wallet,
              title: 'Cash',
              subtitle: 'Pay with cash on delivery',
              onTap: () {
                setState(() => selectedPaymentIndex = 2);
              },
            ),

            PaymentOptionTile(
              icon: Icons.payment,
              title: 'PayPal',
              subtitle: 'Connect your PayPal account',
              onTap: () {},
            ),

            PaymentOptionTile(
              icon: Icons.account_balance,
              title: 'Bank Transfer',
              subtitle: 'Direct bank transfer',
              onTap: () {},
            ),

            24.h.boxH,

            SectionTitle(title: 'More Examples'),
            12.h.boxH,
            CustomListTile(
              icon: Icons.wallet,
              title: 'Digital Wallet',
              subtitle: 'Apple Pay, Google Pay',
              backgroundColor: AppColors.darkSurface.withValues(alpha: 0.5),
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.local_atm,
              title: 'Cash on Delivery',
              subtitle: 'Preferred by 60% of users',
              iconColor: AppColors.secondaryColor,
              iconBackgroundColor: AppColors.secondaryColor.withValues(
                alpha: 0.2,
              ),
              showBorder: true,
              borderColor: AppColors.secondaryColor.withValues(alpha: 0.3),
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.credit_card_outlined,
              title: 'Set as default',
              subtitle: 'Use this for all future payments',
              showArrow: false,
              trailing: Switch(value: true, onChanged: (value) {}),
            ),

            12.h.boxH,

            CustomListTile(
              icon: Icons.security,
              title: 'Payment Security',
              subtitle: 'Manage security settings',
              iconColor: AppColors.primaryColor,
              backgroundColor: AppColors.darkSurface,
              showBorder: true,
              onTap: () {},
            ),

            12.h.boxH,

            CustomListTile(
              icon: Icons.history,
              title: 'Transaction History',
              subtitle: 'View all your transactions',
              dense: true,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
