import 'package:flutter/material.dart';

// TODO(Step 6): Add `import '../models/task.dart';`
import '../models/task.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  // TODO(Step 4): Add `final _controller = TextEditingController();` and
  //   override `dispose()` to call `_controller.dispose()`.
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // TODO(Step 6): Add `_save()` that reads `_controller.text.trim()`,
  //   returns early if empty, and calls `Navigator.pop(context, Task(text))`.
  void _save() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    Navigator.pop(context, Task(text));
  }

  @override
  Widget build(BuildContext context) {
    // TODO(Step 4): Return a Scaffold with AppBar('New task') and a body
    //   containing a TextField(controller: _controller, autofocus: true,
    //   decoration: const InputDecoration(labelText: 'Title')) and a Save
    //   button (onPressed: null for now).
    // TODO(Step 6): Wire the Save button's `onPressed` to `_save`.
    return Scaffold(
      appBar: AppBar(title: const Text('New task · 67122663')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
