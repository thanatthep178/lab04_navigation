import 'package:flutter/material.dart';

// TODO(Step 4): Add `import '../models/task.dart';`

/// S2: type a title, press Enter, pop a new Task back to Home.
/// It never touches Home's list: it only returns a result.
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(Step 4): Return a Scaffold with
    //   appBar: AppBar(title: const Text('Add · [ID]'))  (its back arrow
    //   pops with no value: null; put your student ID in place of [ID])
    //   body: TextField(onSubmitted: (text) { ... })
    // In onSubmitted: final t = text.trim(); if t.isEmpty, return (stay on
    // this screen); otherwise Navigator.pop(context, Task(t)).
    return const Placeholder();
  }
}
