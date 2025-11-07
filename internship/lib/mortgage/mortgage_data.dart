import 'dart:math';
import 'mortgage_data.dart';
import 'mortgage_model.dart';

class MortgageCalculator {
  final MortgageData data;

  MortgageCalculator(this.data);

  double calculateMonthlyPayment() {
    if (data.loanAmount <= 0 || data.interestRate <= 0) return 0;

    double monthlyRate = data.interestRate / 100 / 12;
    int totalMonths = data.loanYears * 12;

    return (data.loanAmount * monthlyRate) /
        (1 - (1 / (pow(1 + monthlyRate, totalMonths))));
  }
}
