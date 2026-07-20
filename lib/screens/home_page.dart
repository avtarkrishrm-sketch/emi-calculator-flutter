import 'package:emi_calculator/constants/app_sizes.dart';
import 'package:emi_calculator/utils/emi_calculator.dart';
import 'package:emi_calculator/widgets/input_card.dart';
import 'package:emi_calculator/widgets/pie_chart_card.dart';
import 'package:emi_calculator/widgets/result_card.dart';
import 'package:emi_calculator/widgets/gradient_background.dart';
import 'package:flutter/material.dart';
//import 'package:share_plus/share_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final loanFocus = FocusNode();
  final interestFocus = FocusNode();
  final tenureFocus = FocusNode();

  String? loanAmountError;
  String? interestRateError;
  String? loanTenureError;

  TextEditingController loanController = TextEditingController();
  double loanAmount = 100000;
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
    setState(() {
      double month = loanTenure * 12;

      monthlyEMI = EmiCalculator.calculateEMI(
        loanAmount: loanAmount,
        interestRate: interestRate,
        loanTenure: loanTenure,
      );

      totalPayment = monthlyEMI * month;

      totalInterest = totalPayment - loanAmount;
    });
  }

  void updateLoanAmount(double value) {
    setState(() {
      loanAmount = value;
      loanController.text = value.toStringAsFixed(0);
    });
  }

  void updateInterestRate(double value) {
    setState(() {
      interestRate = value;
      interestController.text = value.toStringAsFixed(1);
    });
  }

  void updateLoanTenure(double value) {
    setState(() {
      loanTenure = value;
      tenureController.text = value.toStringAsFixed(0);
    });
  }

  @override
  void dispose() {
    loanFocus.dispose();
    interestFocus.dispose();
    tenureFocus.dispose();

    loanController.dispose();
    interestController.dispose();
    tenureController.dispose();
    super.dispose();
  }

  void resetCalculator() {
    loanAmount = 50000;
    interestRate = 8.5;
    loanTenure = 10;

    loanController.text = loanAmount.toInt().toString();
    interestController.text = interestRate.toString();
    tenureController.text = loanTenure.toInt().toString();

    calculateEMI();
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 202, 216, 246),

        appBar: AppBar(
          backgroundColor: Colors.transparent, //const Color(0xFFF6F8FC),
          elevation: 0,
          centerTitle: true,
          scrolledUnderElevation: 0,

          title: Column(
            children: [
              Text(
                'EMI Calculator',
                style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 2),

              Text(
                "Calculate Your Loan EMI Instantly",
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'share') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Share App feature is coming soon!"),
                      duration: Duration(seconds: 4),
                    ),
                  );
                }

                if (value == 'about') {
                  showAboutDialog(
                    context: context,
                    applicationName: 'EMI Calculator',
                    applicationVersion: '1.0.0',

                    applicationIcon: const CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.transparent,
                      backgroundImage: AssetImage("assets/images/logo.png"),
                    ),

                    children: const [
                      SizedBox(height: 10),

                      Text(
                        "A Simple and Professional EMI Calculator",
                        textAlign: TextAlign.justify,
                      ),

                      SizedBox(height: 15),

                      Text(
                        "Developer: Krishna",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  );
                }
              },

              itemBuilder: (context) => [
                PopupMenuItem(value: 'share', child: Text("Share this App")),
                PopupMenuItem(value: 'about', child: Text('About')),
              ],
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InputCard(
                  title: 'Loan Amount :-  ',
                  controller: loanController,
                  focusNode: loanFocus,
                  errorText: loanAmountError,

                  value: loanAmount,
                  min: 10000,
                  max: 10000000,
                  onChanged: updateLoanAmount,

                  prefixText: "₹  ",
                  suffixText: null,

                  onTextChanged: (text) {
                    if (text.isEmpty) {
                      setState(() {
                        loanAmountError = "Loan amount is required";
                      });

                      return;
                    }
                    double? amount = double.tryParse(text);

                    if (amount == null) {
                      setState(() {
                        loanAmountError = "Enter a valid number";
                      });
                      return;
                    }

                    setState(() {
                      if (amount < 10000) {
                        loanAmountError = "Minimum loan amount is ₹10,000";
                      } else if (amount > 10000000) {
                        loanAmountError = "Maximum loan amount is ₹1,00,00,000";
                      } else {
                        loanAmountError = null;
                        loanAmount = amount;
                      }
                    });
                  },

                  onEditingComplete: () {
                    setState(() {
                      if (loanAmount < 10000) {
                        loanAmount = 10000;
                      } else if (loanAmount > 10000000) {
                        loanAmount = 10000000;
                      }

                      loanController.text = loanAmount.toStringAsFixed(0);
                      loanAmountError = null;
                    });

                    loanFocus.unfocus();
                  },
                ),

                InputCard(
                  title: "Interest Rate :-",
                  controller: interestController,
                  focusNode: interestFocus,
                  value: interestRate,
                  errorText: interestRateError,
                  min: 1,
                  max: 50,
                  prefixText: null,
                  suffixText: "  %",
                  onChanged: updateInterestRate,

                  onTextChanged: (text) {
                    if (text.isEmpty) {
                      setState(() {
                        interestRateError = "Interest rate is required";
                      });
                      return;
                    }

                    double? rate = double.tryParse(text);

                    if (rate == null) {
                      setState(() {
                        interestRateError = "Enter a valid number";
                      });
                      return;
                    }

                    setState(() {
                      if (rate < 1) {
                        interestRateError = "Min. interest rate is 1%";
                      } else if (rate > 50) {
                        interestRateError = "Maximum interest rate is 50%";
                      } else {
                        interestRateError = null;
                        interestRate = rate;
                      }
                    });
                  },

                  onEditingComplete: () {
                    setState(() {
                      if (interestRate < 1) {
                        interestRate = 1;
                      } else if (interestRate > 50) {
                        interestRate = 50;
                      }

                      interestController.text = interestRate.toStringAsFixed(1);
                      interestRateError = null;
                    });

                    interestFocus.unfocus();
                  },
                ),

                InputCard(
                  title: "Loan Tenure :-",
                  controller: tenureController,
                  focusNode: tenureFocus,
                  value: loanTenure,
                  errorText: loanTenureError,
                  min: 1,
                  max: 50,
                  prefixText: null,
                  suffixText: "  Years",

                  onChanged: updateLoanTenure,

                  onTextChanged: (text) {
                    if (text.isEmpty) {
                      setState(() {
                        loanTenureError = "Loan tenure is required";
                      });
                      return;
                    }

                    double? years = double.tryParse(text);

                    if (years == null) {
                      setState(() {
                        loanTenureError = "Enter a valid number";
                      });
                      return;
                    }

                    setState(() {
                      if (years < 1) {
                        loanTenureError = "Minimum tenure is 1 year";
                      } else if (years > 50) {
                        loanTenureError = "Maximum tenure is 50 years";
                      } else {
                        loanTenureError = null;
                        loanTenure = years;
                      }
                    });
                  },

                  onEditingComplete: () {
                    setState(() {
                      if (loanTenure < 1) {
                        loanTenure = 1;
                      } else if (loanTenure > 50) {
                        loanTenure = 50;
                      }

                      tenureController.text = loanTenure.toStringAsFixed(0);
                      loanTenureError = null;
                    });

                    tenureFocus.unfocus();
                  },
                ),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: calculateEMI,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      elevation: 6,
                      shadowColor: Colors.blue.withValues(alpha: 0.35),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radius),
                      ),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calculate_rounded, size: 22),
                        SizedBox(width: 10),

                        Text(
                          "Calculate Monthly EMI",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: .5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSizes.gap),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 700),

                  transitionBuilder: (child, animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },

                  child: ResultCard(
                    key: ValueKey(monthlyEMI),
                    monthlyEMI: monthlyEMI,
                    totalInterest: totalInterest,
                    totalPayment: totalPayment,
                  ),
                ),

                const SizedBox(height: AppSizes.gap),

                PieChartCard(interest: totalInterest, principle: loanAmount),

                const SizedBox(height: AppSizes.gap),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: OutlinedButton(
                    onPressed: resetCalculator,

                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF2563EB),

                      side: const BorderSide(
                        color: Color(0xFF2563EB),
                        width: 1.5,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radius),
                      ),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.refresh_rounded),
                        SizedBox(width: 8),

                        Text(
                          "Reset Calculator",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
