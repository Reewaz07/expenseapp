import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hamro_bazar/categorystatemgmt/category_riverood.dart';
import 'package:hamro_bazar/common/widgetss/note_field.dart';
import 'package:hamro_bazar/common/widgetss/save_widget.dart';

class AddCategoryButtonSheet extends ConsumerStatefulWidget {
  AddCategoryButtonSheet({super.key});

  @override
  ConsumerState<AddCategoryButtonSheet> createState() =>
      _AddCategoryButtonSheetState();
}

class _AddCategoryButtonSheetState
    extends ConsumerState<AddCategoryButtonSheet> {
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _emojiController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context).viewInsets;
    return SizedBox(
      height: 800,
      child: Padding(
        padding: EdgeInsets.only(bottom: mediaQuery.bottom),
        child: Column(
          children: [
            Text("Add Category", style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            NoteField(
              controller: _noteController,
              title: 'New Category',
              hintText: 'Enter new category',
            ),
            SizedBox(height: 10),
            NoteField(
              controller: _emojiController,
              title: 'New Category',
              hintText: 'Select a emoji',
            ),
            SaveButton(
              onPressed: () {
                ref
                    .read(myNotifierProvider.notifier)
                    .addCategory(_noteController.text, _emojiController.text);
                Navigator.pop(context);
              },
              label: 'Save Category',
            ),
          ],
        ),
      ),
    );
  }
}
