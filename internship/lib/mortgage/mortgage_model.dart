import 'package:flutter/foundation.dart';

@immutable
class MortgageData {
  final double homePrice;
  final double downPayment;
  final int loanYears;
  final double interestRate;

  const MortgageData({
    required this.homePrice,
    required this.downPayment,
    required this.loanYears,
    required this.interestRate,
  });

  double get loanAmount => (homePrice - downPayment).clamp(0, homePrice);
}
