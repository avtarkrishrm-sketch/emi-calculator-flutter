import 'dart:math';

class EmiCalculator {
  static double calculateEMI({
    required double loanAmount,
    required double interestRate,
    required double loanTenure,
  }) {
    double monthlyRate = interestRate / (12 * 100);
    double month = loanTenure * 12;

    return (loanAmount * monthlyRate * pow(1 + monthlyRate, month)) /
        (pow(1 + monthlyRate, month) - 1);

  }
}
