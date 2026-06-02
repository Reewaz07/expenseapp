import 'package:flutter/material.dart';

class ExpensesSection extends StatefulWidget {
  const ExpensesSection({super.key});

  @override
  State<ExpensesSection> createState() => _ExpensesSectionState();
}

class _ExpensesSectionState extends State<ExpensesSection> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Container(
            height: 120,
            width: 170,
            color: const Color(0xff1f2937),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: Icon(Icons.add, color: Colors.green, size: 22),
                ),
                Text(
                  "Add Expenses",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Container(
            height: 120,
            width: 170,
            color: const Color(0xff1f2937),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Center(
                  child: InkWell(
                    child: Icon(Icons.qr_code, size: 40, color: Colors.white),
                  ),
                ),
                // SizedBox(height: 30),
                Text(
                  "Scan Reciept",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
