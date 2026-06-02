import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hamro_bazar/model/category.dart';
import 'package:hamro_bazar/model/expenses_model.dart';

final myHistotryNotifier = NotifierProvider<NewRoverpod, List<Expenses>>(
  () => NewRoverpod(),
);

class NewRoverpod extends Notifier<List<Expenses>> {
  @override
  List<Expenses> build() {
    return [];
  }

  void addExpenses({required Category category, required double amounnt}) {
    state = [
      ...state,
      Expenses(dateTime: DateTime.now(), category: category, amount: amounnt),
    ];

    print("save");
  }
}
