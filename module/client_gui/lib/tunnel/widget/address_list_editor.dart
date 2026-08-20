import 'package:ff_common_widget/container/light_box.dart';
import 'package:flutter/material.dart';

class AddressListEditor extends StatefulWidget {
  final List<String> list;

  const AddressListEditor({
    super.key,
    required this.list,
  });

  @override
  State<AddressListEditor> createState() => _AddressListEditorState();
}

class _AddressListEditorState<T> extends State<AddressListEditor> {
  late final list = widget.list;

  late final newItemTextEdit = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 7,
      children: [
        // list
        LightBox(
          height: 120,
          padding: EdgeInsets.all(8),
          child: list.isEmpty
              ? Center(child: Text('empty'))
              : SingleChildScrollView(
                  padding: EdgeInsets.only(right: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 5,
                    children: [
                      ...list.indexed.map(
                        (pair) => LightBox(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          child: Row(
                            children: [
                              Expanded(child: Text(pair.$2)),
                              IconButton(
                                onPressed: () {
                                  setState(() => list.removeAt(pair.$1));
                                },
                                icon: Icon(Icons.close),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),

        // add
        Row(
          spacing: 5,
          children: [
            Expanded(
              child: TextField(
                controller: newItemTextEdit,
                decoration: InputDecoration(
                  hintText: 'ex) 100.100.100.100',
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            ElevatedButton(
              onPressed: !isValidAddress(newItemTextEdit.text)
                  ? null
                  : () {
                      final newItem = newItemTextEdit.text.trim();
                      if (newItem.isEmpty) return;
                      setState(() => list.add(newItem));
                      newItemTextEdit.clear();
                    },
              child: Text('add'),
            ),
          ],
        ),
      ],
    );
  }

  bool isValidAddress(String address) {
    if (address.isEmpty) return false;
    final parts = address.split('.');
    if (parts.length != 4) return false;
    for (final part in parts) {
      final num = int.tryParse(part);
      if (num == null || num < 0 || num > 255) return false;
    }
    return true;
  }
}
