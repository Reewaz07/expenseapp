import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hamro_bazar/categorystatemgmt/category_riverood.dart';
import 'package:hamro_bazar/categorystatemgmt/new_roverpod.dart';
import 'package:hamro_bazar/common/widgetss/custom_expenses_list.dart';
import 'package:hamro_bazar/common/widgetss/custom_filterchip_history.dart';
import 'package:hamro_bazar/dashboard/homepagesection/custom_appbar.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final histories = ref.watch(filteredExpenseProvider);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 59, 72, 91),
      appBar: CustomAppbar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "History",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            Text(
              "Review your history",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [FilterChipRow()]),
            ),

            //oday Section
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: histories.length,
              itemBuilder: (context, index) {
                return CustomExpensesList(expenses: histories[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
