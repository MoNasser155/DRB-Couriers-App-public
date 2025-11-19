import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_method_card.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_option_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/custom_switsh_button.dart';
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
        padding: context.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            12.h.boxH,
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
              backgroundColor: context.secondaryContainer,
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.local_atm,
              title: 'Cash on Delivery',
              subtitle: 'Preferred by 60% of users',
              iconColor: context.colorScheme.secondary,
              iconBackgroundColor: context.secondaryContainer,
              showBorder: true,
              borderColor: context.colorScheme.outline,
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.credit_card_outlined,
              title: 'Set as default',
              subtitle: 'Use this for all future payments',
              showArrow: false,
              trailing: CustomSwitchButton(value: true),
            ),

            12.h.boxH,

            CustomListTile(
              icon: Icons.security,
              title: 'Payment Security',
              subtitle: 'Manage security settings',
              iconColor: context.colorScheme.secondary,
              backgroundColor: context.secondaryContainer,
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
            12.h.boxH,
          ],
        ),
      ),
    );
  }
}
