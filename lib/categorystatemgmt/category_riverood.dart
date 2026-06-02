import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hamro_bazar/categorystatemgmt/new_roverpod.dart';
import 'package:hamro_bazar/model/category.dart';
import 'package:hamro_bazar/model/expenses_model.dart';

final myNotifierProvider = NotifierProvider<CategoryRiverood, List<Category>>(
  () => CategoryRiverood(),
);
final selectedCategoryProvider = StateProvider<Category?>((ref) => null);

final filteredExpenseProvider = Provider<List<Expenses>>((ref) {
  final expenses = ref.watch(myHistotryNotifier);
  final selectedcategory = ref.watch(selectedCategoryProvider);

  print('Selected: ${selectedcategory?.categoryname}');
  print('Expenses: ${expenses.map((e) => e.category.categoryname).toList()}');
  if (selectedcategory == null) {
    return expenses;
  }
  for (var e in expenses) {
    print(
      'Comparing: "${e.category.categoryname}" == "${selectedcategory.categoryname}" → ${e.category.categoryname == selectedcategory.categoryname}',
    );
  }
  return expenses
      .where((e) => e.category.categoryname == selectedcategory.categoryname)
      .toList();
});

class CategoryRiverood extends Notifier<List<Category>> {
  @override
  List<Category> build() {
    return [Category(categoryname: "Add", emoji: "+")];
  }

  void addCategory(String categoryname, String emoji) {
    state = [...state, Category(categoryname: categoryname, emoji: emoji)];
  }

  void switchSelection(Category selectedCategory) {
    state = state.map((category) {
      return Category(
        categoryname: category.categoryname,
        emoji: category.emoji,
        isSelected: category == selectedCategory,
      );
    }).toList();
  }
}
