import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hamro_bazar/categorystatemgmt/category_riverood.dart';

class FilterChipRow extends ConsumerWidget {
  const FilterChipRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get categories list from your provider
    final categories = ref.watch(myNotifierProvider);

    // Get currently selected category
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // All chip
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: const Text('All'),
              selected: selectedCategory == null,
              onSelected: (_) {
                ref.read(selectedCategoryProvider.notifier).state = null;
              },
              selectedColor: Colors.green,
              backgroundColor: Colors.transparent,
              labelStyle: TextStyle(
                color: selectedCategory == null ? Colors.white : Colors.grey,
              ),
              side: BorderSide(
                color: selectedCategory == null ? Colors.green : Colors.grey,
              ),
              showCheckmark: false,
            ),
          ),

          // Category chips
          ...categories.map((category) {
            final isActive =
                selectedCategory?.categoryname == category.categoryname;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text('${category.emoji} ${category.categoryname}'),
                selected: isActive,
                onSelected: (_) {
                  ref.read(selectedCategoryProvider.notifier).state = category;
                },
                selectedColor: Colors.green,
                backgroundColor: Colors.transparent,
                labelStyle: TextStyle(
                  color: isActive ? Colors.white : Colors.grey,
                ),
                side: BorderSide(color: isActive ? Colors.green : Colors.grey),
                showCheckmark: false,
              ),
            );
          }),
        ],
      ),
    );
  }
}
