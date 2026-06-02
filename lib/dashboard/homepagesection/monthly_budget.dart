import 'package:flutter/material.dart';

class MonthlyBudget extends StatefulWidget {
  const MonthlyBudget({super.key});

  @override
  State<MonthlyBudget> createState() => _MonthlyBudgetState();
}

class _MonthlyBudgetState extends State<MonthlyBudget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 08, vertical: 05),
      child: Container(
        height: 150,
        width: 390,

        decoration: BoxDecoration(
          color: const Color(0xff1f2937),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Monthly Budget",
                    style: TextStyle(color: Colors.white, fontSize: 28),
                  ),
                  Text("75% Used", style: TextStyle(color: Colors.white)),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rs. 5000 spent",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  Text(
                    "Rs 50,000 Limit",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
