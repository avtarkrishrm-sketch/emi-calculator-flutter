///this is code of HomePage

//import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'package:emi_calculator/utils/emi_calculator.dart';
import 'package:emi_calculator/widgets/input_card.dart';
import 'package:flutter/material.dart';
import 'package:emi_calculator/utils/currency_formatter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController loanController = TextEditingController();
  double loanAmount = 50000;
  double interestRate = 8.5;
  double loanTenure = 10;
  TextEditingController interestController = TextEditingController();
  TextEditingController tenureController = TextEditingController();

  double monthlyEMI = 0;
  double totalInterest = 0;
  double totalPayment = 0;

  @override
  void initState() {
    super.initState();

    loanController.text = loanAmount.toInt().toString();
    interestController.text = interestRate.toString();
    tenureController.text = loanTenure.toInt().toString();

    calculateEMI();
  }

  void calculateEMI() {
    double month = loanTenure * 12;

    monthlyEMI = EmiCalculator.calculateEMI(
      loanAmount: loanAmount,
      interestRate: interestRate,
      loanTenure: loanTenure,
    );

    totalPayment = monthlyEMI * month;

    totalInterest = totalPayment - loanAmount;
  }

  @override
  void dispose() {
    loanController.dispose();
    interestController.dispose();
    tenureController.dispose();
    super.dispose();
  }

  void resetCalculator() {
    setState(() {
      loanAmount = 50000;
      interestRate = 8.5;
      loanTenure = 10;

      loanController.text = loanAmount.toInt().toString();
      interestController.text = interestRate.toString();
      tenureController.text = loanTenure.toInt().toString();

      calculateEMI();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8FC),
        elevation: 0,
        centerTitle: true,
        title: const Column(
          children: [
            Text(
              'EMI Calculator',
              style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Calculate Your Loan EMI Instantly",
              style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const Text(
              //   'Loan Amount',
              //   style: TextStyle(
              //     fontSize: 18,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xFF0F172A),
              //   ),
              // ),
              //const SizedBox(height: 12),

              // Card(
              //   elevation: 4,

              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(20),
              //   ),

              //   child: Padding(
              //     padding: const EdgeInsets.all(20.0),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,

              //       children: [
              //         TextField(
              //           controller: loanController,
              //           onChanged: (value) {
              //             double? amount = double.tryParse(value);

              //             if (amount != null) {
              //               if (amount < 10000) {
              //                 amount = 10000;
              //               }

              //               if (amount > 10000000) {
              //                 amount = 10000000;
              //               }
              //               setState(() {
              //                 loanAmount = amount!;
              //               });
              //             }
              //           },

              //           keyboardType: const TextInputType.numberWithOptions(
              //             decimal: true,
              //           ),

              //           decoration: InputDecoration(
              //             prefixText: "₹  ",
              //             hintText: "Enter Loan Amount",

              //             filled: true,
              //             fillColor: const Color(0xFFF8FAFC),

              //             enabledBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFFE2E8F0),
              //               ),
              //             ),

              //             focusedBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFF2563EB),
              //                 width: 2,
              //               ),
              //             ),
              //           ),
              //         ),

              //         const SizedBox(height: 20),

              //         Slider(
              //           value: loanAmount,
              //           min: 10000,
              //           max: 10000000,
              //           onChanged: (value) {
              //             setState(() {
              //               loanAmount = value;

              //               loanController.text = value.toInt().toString();

              //               calculateEMI();
              //             });
              //           },
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              const SizedBox(height: 12),

              InputCard(
                title: 'Loan Amount',
                controller: loanController,

                prefixText: "₹  ",
                suffixText: null,

                onTextChanged: (text) {
                  setState(() {
                    double amount = double.tryParse(text) ?? 10000;
                    loanAmount = amount.clamp(10000, 10000000);
                    loanController.text = loanAmount.toStringAsFixed(0);
                    calculateEMI();
                  });
                },
                value: loanAmount,
                min: 10000,
                max: 10000000,
                onChanged: (value) {
                  setState(() {
                    loanAmount = value;
                    loanController.text = value.toStringAsFixed(0);
                    calculateEMI();
                  });
                },
              ),

              const SizedBox(height: 12),

              // const Text(
              //   'Interest Rate',
              //   style: TextStyle(
              //     fontSize: 18,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xFF0F172A),
              //   ),
              // ),

              // const SizedBox(height: 12),

              // Card(
              //   elevation: 4,

              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(20),
              //   ),

              //   child: Padding(
              //     padding: const EdgeInsets.all(20.0),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,

              //       children: [
              //         TextField(
              //           controller: interestController,
              //           onChanged: (value) {
              //             double? amount = double.tryParse(value);

              //             if (amount != null) {
              //               if (amount < 1) {
              //                 amount = 1;
              //               }

              //               if (amount > 40) {
              //                 amount = 40;
              //               }
              //               setState(() {
              //                 interestRate = amount!;
              //               });
              //             }
              //           },

              //           keyboardType: const TextInputType.numberWithOptions(
              //             decimal: true,
              //           ),

              //           decoration: InputDecoration(
              //             suffixText: "  % ",
              //             hintText: "Enter Interest Rate",

              //             filled: true,
              //             fillColor: const Color(0xFFF8FAFC),

              //             enabledBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFFE2E8F0),
              //               ),
              //             ),

              //             focusedBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFF2563EB),
              //                 width: 2,
              //               ),
              //             ),
              //           ),
              //         ),

              //         const SizedBox(height: 20),

              //         Slider(
              //           value: interestRate,
              //           min: 1,
              //           max: 50,
              //           divisions: 290,

              //           onChanged: (value) {
              //             setState(() {
              //               interestRate = value;

              //               interestController.text = value.toStringAsFixed(1);

              //               calculateEMI();
              //             });
              //           },
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              InputCard(
                title: "Interest Rate",
                controller: interestController,
                value: interestRate,
                min: 1,
                max: 40,
                prefixText: null,
                suffixText: "  %",
                onChanged: (value) {
                  setState(() {
                    interestRate = value;
                    interestController.text = value.toStringAsFixed(0);
                    calculateEMI();
                  });
                },
                onTextChanged: (text) {
                  setState(() {
                    double rate = double.tryParse(text) ?? 8.0;
                    interestRate = rate.clamp(1.0, 40.0);
                    calculateEMI();
                  });
                },
              ),

              // const SizedBox(height: 12),

              // const Text(
              //   'Loan Tenure',
              //   style: TextStyle(
              //     fontSize: 18,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xFF0F172A),
              //   ),
              // ),

              // const SizedBox(height: 12),

              // Card(
              //   elevation: 4,

              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(20),
              //   ),

              //   child: Padding(
              //     padding: const EdgeInsets.all(20.0),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,

              //       children: [
              //         TextField(
              //           controller: tenureController,
              //           onChanged: (value) {
              //             double? amount = double.tryParse(value);

              //             if (amount != null) {
              //               if (amount < 1) {
              //                 amount = 1;
              //               }

              //               if (amount > 40) {
              //                 amount = 40;
              //               }
              //               setState(() {
              //                 loanTenure = amount!;
              //               });
              //             }
              //           },

              //           keyboardType: const TextInputType.numberWithOptions(
              //             decimal: true,
              //           ),

              //           decoration: InputDecoration(
              //             suffixText: " Years ",

              //             hintText: "Enter Loan Tenure",

              //             filled: true,
              //             fillColor: const Color(0xFFF8FAFC),

              //             enabledBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFFE2E8F0),
              //               ),
              //             ),

              //             focusedBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(12),
              //               borderSide: const BorderSide(
              //                 color: Color(0xFF2563EB),
              //                 width: 2,
              //               ),
              //             ),
              //           ),
              //         ),

              //         const SizedBox(height: 20),

              //         Slider(
              //           value: loanTenure,
              //           min: 1,
              //           max: 40,
              //           divisions: 29,

              //           onChanged: (value) {
              //             setState(() {
              //               loanTenure = value;
              //               tenureController.text = value.toInt().toString();
              //               calculateEMI();
              //             });
              //           },
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              // SizedBox(height: 20),
              InputCard(
                title: "Loan Tenure",
                controller: tenureController,
                value: loanTenure,
                min: 1,
                max: 50,
                prefixText: null,
                suffixText: "  Years",

                onChanged: (value) {
                  setState(() {
                    loanTenure = value;
                    tenureController.text = value.toStringAsFixed(0);
                    calculateEMI();
                  });
                },
                onTextChanged: (text) {
                  setState(() {
                    double years = double.tryParse(text) ?? 20;
                    loanTenure = years.clamp(1.0, 50.0);
                    calculateEMI();
                  });
                },
              ),

              Card(
                elevation: 4,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "EMI Summary: ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      buildResultRow(
                        "Monthly EMI : ",
                        //"₹ ${monthlyEMI.toStringAsFixed(2)}",
                        CurrencyFormatter.formatter.format(monthlyEMI),
                      ),

                      const Divider(),

                      buildResultRow(
                        "Total Interest : ",
                        //"₹ ${totalInterest.toStringAsFixed(2)}",
                        CurrencyFormatter.formatter.format(totalInterest),
                      ),

                      const Divider(),

                      buildResultRow(
                        "Total Payment : ",
                        //"₹ ${totalPayment.toStringAsFixed(2)}",
                        CurrencyFormatter.formatter.format(totalPayment),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: resetCalculator,
                  child: const Text(
                    "Reset Calculator",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildResultRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),

    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(title, style: const TextStyle(fontSize: 16)),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2563EB),
          ),
        ),
      ],
    ),
  );
}



// Card(
                //   elevation: 6,

                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(AppSizes.radius),
                //   ),

                //   child: Padding(
                //     padding: const EdgeInsets.all(AppSizes.padding),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         Text(
                //           "EMI Summary: ",
                //           style: TextStyle(
                //             fontSize: 20,
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),

                //         const SizedBox(height: AppSizes.gap),

                //         buildResultRow(
                //           "Monthly EMI : ",
                //           //"₹ ${monthlyEMI.toStringAsFixed(2)}",
                //           CurrencyFormatter.formatter.format(monthlyEMI),
                //         ),

                //         const Divider(),

                //         buildResultRow(
                //           "Total Interest : ",
                //           //"₹ ${totalInterest.toStringAsFixed(2)}",
                //           CurrencyFormatter.formatter.format(totalInterest),
                //         ),

                //         const Divider(),

                //         buildResultRow(
                //           "Total Payment : ",
                //           //"₹ ${totalPayment.toStringAsFixed(2)}",
                //           CurrencyFormatter.formatter.format(totalPayment),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),