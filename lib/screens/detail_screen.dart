import 'package:flutter/material.dart';
import '../models/task.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  // TODO(Step 7): Add a button/action that marks the task done and pops
  //   `true` via `Navigator.pop(context, true)`.

  @override
  Widget build(BuildContext context) {
    // TODO(Step 7): Return a Scaffold with AppBar showing student ID,
    //   displaying `task.title` and `task.status`, and a button to mark done.
    return Scaffold(
      appBar: AppBar(title: Text('${task.title} · 67122663')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Center(
              child: FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Mark Done'),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
