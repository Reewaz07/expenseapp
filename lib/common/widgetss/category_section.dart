import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hamro_bazar/categorystatemgmt/category_riverood.dart';
import 'package:hamro_bazar/common/widgetss/add_category_button_sheet.dart';
import 'category_card.dart'; // ← import CategoryCard

class CategorySection extends ConsumerStatefulWidget {
  final ValueChanged<String>? onCategoryChanged;

  const CategorySection({super.key, this.onCategoryChanged});

  @override
  ConsumerState<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends ConsumerState<CategorySection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Category",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        Consumer(
          builder: (context, ref, child) {
            final categories = ref.watch(myNotifierProvider);

            return GridView.builder(
              shrinkWrap: true, // ← essential
              physics: NeverScrollableScrollPhysics(), // ← essential
              itemCount: categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1, // ← square cards
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                final label = category.categoryname;
                return CategoryCard(
                  label: label,
                  icon: category.emoji,
                  isSelected: category.isSelected,
                  onTap: () {
                    if (label == "Add") {
                      showModalBottomSheet(
                        isScrollControlled: true,
                        context: context,
                        builder: (context) {
                          return AddCategoryButtonSheet();
                        },
                      );
                    } else {
                      ref
                          .read(myNotifierProvider.notifier)
                          .switchSelection(category);
                      // todo
                      widget.onCategoryChanged?.call(label);
                    } // ← notify parent
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }
}
