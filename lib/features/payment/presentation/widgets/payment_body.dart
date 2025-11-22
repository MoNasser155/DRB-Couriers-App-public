import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/widgets/custom_list_tile.dart';
import 'package:courier_app/core/widgets/section_title.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_method_card.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_option_title.dart';
import 'package:easy_localization/easy_localization.dart';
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
            SectionTitle(title: 'profile.saved_methods'.tr()),
            12.h.boxH,

            PaymentMethodCard(
              icon: Icons.credit_card,
              title: 'profile.visa_card'.tr(),
              subtitle: 'profile.visa_expires'.tr(),
              selected: selectedPaymentIndex == 0,
              onTap: () {
                setState(() => selectedPaymentIndex = 0);
              },
            ),
            12.h.boxH,

            PaymentMethodCard(
              icon: Icons.credit_card,
              title: 'profile.mastercard'.tr(),
              subtitle: 'profile.mastercard_expires'.tr(),
              selected: selectedPaymentIndex == 1,
              onTap: () {
                setState(() => selectedPaymentIndex = 1);
              },
            ),
            12.h.boxH,

            AddPaymentCard(),

            24.h.boxH,

            SectionTitle(title: 'profile.other_options'.tr()),
            12.h.boxH,

            PaymentOptionTile(
              icon: Icons.account_balance_wallet,
              title: 'profile.cash'.tr(),
              subtitle: 'profile.cash_subtitle'.tr(),
              onTap: () {
                setState(() => selectedPaymentIndex = 2);
              },
            ),

            PaymentOptionTile(
              icon: Icons.payment,
              title: 'profile.paypal'.tr(),
              subtitle: 'profile.paypal_subtitle'.tr(),
              onTap: () {},
            ),

            PaymentOptionTile(
              icon: Icons.account_balance,
              title: 'profile.bank_transfer'.tr(),
              subtitle: 'profile.bank_transfer_subtitle'.tr(),
              onTap: () {},
            ),

            24.h.boxH,

            SectionTitle(title: 'profile.more_examples'.tr()),
            12.h.boxH,
            CustomListTile(
              icon: Icons.wallet,
              title: 'profile.digital_wallet'.tr(),
              subtitle: 'profile.digital_wallet_subtitle'.tr(),
              backgroundColor: context.secondaryContainer,
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.local_atm,
              title: 'profile.cash_on_delivery'.tr(),
              subtitle: 'profile.cash_on_delivery_subtitle'.tr(),
              iconColor: context.colorScheme.secondary,
              iconBackgroundColor: context.secondaryContainer,
              showBorder: true,
              borderColor: context.colorScheme.outline,
              onTap: () {},
            ),

            12.h.boxH,
            CustomListTile(
              icon: Icons.credit_card_outlined,
              title: 'profile.set_as_default'.tr(),
              subtitle: 'profile.set_as_default_subtitle'.tr(),
              showArrow: false,
              trailing: CustomSwitchButton(value: true),
            ),

            12.h.boxH,

            CustomListTile(
              icon: Icons.security,
              title: 'profile.payment_security'.tr(),
              subtitle: 'profile.mange_security'.tr(),
              iconColor: context.colorScheme.secondary,
              backgroundColor: context.secondaryContainer,
              showBorder: true,
              onTap: () {},
            ),

            12.h.boxH,

            CustomListTile(
              icon: Icons.history,
              title: 'profile.transaction_history'.tr(),
              subtitle: 'profile.transaction_history'.tr(),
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
