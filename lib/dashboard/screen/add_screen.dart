import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hamro_bazar/categorystatemgmt/category_riverood.dart';
import 'package:hamro_bazar/categorystatemgmt/new_roverpod.dart';
import 'package:hamro_bazar/common/widgetss/amount_input.dart';
import 'package:hamro_bazar/common/widgetss/category_section.dart';
import 'package:hamro_bazar/common/widgetss/date_feild.dart';
import 'package:hamro_bazar/common/widgetss/note_field.dart';
import 'package:hamro_bazar/common/widgetss/save_widget.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  String _selectedCategory = 'FOOD';
  DateTime _selectedDate = DateTime.now();

  void _saveExpense() {
    final amount = double.tryParse(_amountController.text);
    // basic validation
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please enter a valid amount")));
      return;
    } else {
      final selectedCategory = ref
          .watch(myNotifierProvider)
          .firstWhere((element) => element.isSelected == true);
      ref
          .read(myHistotryNotifier.notifier)
          .addExpenses(
            category: selectedCategory,
            amounnt: double.parse(_amountController.text),
          );
    }

    // your save logic here
    print("Amount: $amount");
    print("Category: $_selectedCategory");
    print("Date: $_selectedDate");
    print("Note: ${_noteController.text}");

    // e.g. context.go('/history') after saving
  }

  @override
  void dispose() {
    _amountController.dispose(); // ← always dispose controllers
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 59, 72, 91),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () {}, // go_router
        ),
        title: Text(
          "New Expense",
          style: TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Amount Input ──
            Center(
              child: AmountInput(
                controller: _amountController,
                onChanged: (val) {},
              ),
            ),
            SizedBox(height: 28),

            // ── Category Section ──
            CategorySection(
              onCategoryChanged: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            SizedBox(height: 24),

            // ── Date Field ──
            DateField(
              onDateChanged: (date) {
                setState(() => _selectedDate = date);
              },
            ),
            SizedBox(height: 24),

            // ── Note Field ──
            NoteField(
              controller: _noteController,
              onChanged: (val) {},
              title: 'Notes',
              hintText: 'What was this for?',
            ),
            SizedBox(height: 32),

            // ── Save Button ──
            SaveButton(onPressed: _saveExpense),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
