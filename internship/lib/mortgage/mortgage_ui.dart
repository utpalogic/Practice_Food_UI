import 'package:flutter/material.dart';
import 'mortgage_data.dart';
import 'mortgage_model.dart';

class MortgageScreen extends StatefulWidget {
  const MortgageScreen({super.key});

  @override
  State<MortgageScreen> createState() => _MortgageScreenState();
}

class _MortgageScreenState extends State<MortgageScreen> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController homePriceController = TextEditingController();
  final TextEditingController downPaymentController = TextEditingController();

  int? selectedLoanYears = 0;
  double? selectedInterestRate;

  final List<int> loanOptions = [30, 20, 15, 10, 5, 0];
  final List<double> bankRates = [6.5, 7.0, 7.5, 8.0];

  double? monthlyPayment;

  void calculate() {
    if (formKey.currentState!.validate()) {
      final data = MortgageData(
        homePrice: double.parse(homePriceController.text),
        downPayment: double.parse(downPaymentController.text),
        loanYears: selectedLoanYears ?? 30,
        interestRate: selectedInterestRate ?? bankRates.first,
      );

      final calc = MortgageCalculator(data);

      if (data.loanAmount <= 0) {
        setState(() {
          monthlyPayment = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "No loan required — you have fully paid the home price.",
            ),
            backgroundColor: Colors.green,
          ),
        );
        return;
      }

      setState(() {
        monthlyPayment = calc.calculateMonthlyPayment();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculate Mortgage"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Home Price"),
              const SizedBox(height: 8),
              TextFormField(
                controller: homePriceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixText: "\$ ",
                  hintText: "Enter total Home Price",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter home price";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter valid number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Text("Down Payment"),
              SizedBox(height: 8),
              TextFormField(
                controller: downPaymentController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  prefixText: "\$ ",
                  hintText: "Enter Down Payment",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter down payment";
                  }
                  final down = double.tryParse(value);
                  final price = double.tryParse(homePriceController.text);
                  if (down == null) return "Enter valid number";
                  if (price != null && down > price) {
                    return "Down payment cannot exceed home price";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              const Text("Length of Loan (years)"),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                value: selectedLoanYears,
                items: loanOptions
                    .map(
                      (year) =>
                          DropdownMenuItem(value: year, child: Text("$year")),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedLoanYears = value;
                  });
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),

              const Text("Interest Rate"),
              const SizedBox(height: 8),
              DropdownButtonFormField<double>(
                value: selectedInterestRate,
                items: bankRates
                    .map(
                      (rate) =>
                          DropdownMenuItem(value: rate, child: Text("$rate %")),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedInterestRate = value;
                  });
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: calculate,
                  child: const Text("Calculate"),
                ),
              ),
              const SizedBox(height: 20),

              if (monthlyPayment != null)
                Text(
                  "Monthly Payment: \$${monthlyPayment!.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
