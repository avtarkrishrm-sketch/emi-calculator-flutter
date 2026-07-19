import 'package:emi_calculator/constants/app_sizes.dart';
import 'package:emi_calculator/utils/currency_formatter.dart';
//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final double monthlyEMI;
  final double totalInterest;
  final double totalPayment;

  const ResultCard({
    super.key,
    required this.monthlyEMI,
    required this.totalInterest,
    required this.totalPayment,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),

      child: Padding(
        padding: EdgeInsets.all(AppSizes.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_rounded,
                  color: Color(0xFF2563EB),
                  size: 28,
                ),

                SizedBox(width: 10),

                Text(
                  "Loan Summary: ",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 10),

            //Text("Monthly EMI: ₹ ${monthlyEMI.toStringAsFixed(2)}"),
            //_buildResultShow("Monthly EMI", monthlyEMI),
            Center(
              child: Column(
                children: [
                  const Text(
                    "Monthly EMI",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    //"₹  ${monthlyEMI.toStringAsFixed(2)}",
                    CurrencyFormatter.format(monthlyEMI),

                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            const Divider(),

            _buildResultShow("Total Interest Payble: ", totalInterest),

            const Divider(height: 25),

            _buildResultShow("Total Amount Payble: ", totalPayment),
          ],
        ),
      ),
    );
  }
}

Widget _buildResultShow(String title, double value) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,

    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF475569),
        ),
      ),

      Text(
        //"₹ ${value.toStringAsFixed(2)}",
        CurrencyFormatter.format(value),

        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2563EB),
        ),
      ),
    ],
  );
}
