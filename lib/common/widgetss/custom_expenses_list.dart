import 'package:flutter/material.dart';
import 'package:hamro_bazar/model/expenses_model.dart';
import 'package:intl/intl.dart';

class CustomExpensesList extends StatefulWidget {
  final Expenses expenses;
  const CustomExpensesList({super.key, required this.expenses});

  @override
  State<CustomExpensesList> createState() => _CustomExpensesListState();
}

class _CustomExpensesListState extends State<CustomExpensesList> {
  @override
  Widget build(BuildContext context) {
    String formatteddate = DateFormat(
      'yyyy-MM-dd HH:hh',
    ).format(widget.expenses.dateTime);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xff1f2937),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    Container(
                      height: 38,
                      width: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: Text(widget.expenses.category.emoji),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.expenses.category.categoryname,
                          style: TextStyle(color: Colors.amber),
                        ),
                        Text(
                          formatteddate,
                          style: TextStyle(color: Colors.amber),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  widget.expenses.amount.toString(),
                  style: TextStyle(color: Colors.blue, fontSize: 22),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
