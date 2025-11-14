import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final String asAtDate;
  final String currency;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.asAtDate,
    this.currency = '₦',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 103,
      padding: const EdgeInsets.only(left: 15, right: 15, top: 15, bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFD1E5E6),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Current Balance ($currency)',
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 11),
              Text(
                'As at $asAtDate',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: '\$ ',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111111),
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: balance.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111111),
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
