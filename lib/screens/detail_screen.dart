import 'package:flutter/material.dart';

// TODO(Step 6): Add `import '../models/task.dart';`

/// S3: receives a Task through the constructor; "Mark done" pops true.
/// (This is what the `stful` snippet generates for the name DetailScreen.)
class DetailScreen extends StatefulWidget {
  // TODO(Step 6): Add `required this.task` to the constructor:
  //   const DetailScreen({super.key, required this.task});
  const DetailScreen({super.key});

  // TODO(Step 6): Add the field `final Task task;`

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // TODO(Step 8): Add the field
  //   final _app = AppLifecycleListener(
  //       onPause: () => debugPrint('App: paused'));

  // TODO(Step 8): Override initState: call super.initState(), then
  //   debugPrint('Detail: initState');

  // TODO(Step 8): Override dispose: _app.dispose();
  //   debugPrint('Detail: dispose'); then super.dispose();

  // TODO(Step 6): Add `void _done() => Navigator.pop(context, true);`

  @override
  Widget build(BuildContext context) {
    // TODO(Step 6): final t = widget.task; then return a Scaffold with
    //   appBar: AppBar(title: Text('${t.title} · [ID]')),
    //   body: Center(child: FilledButton(onPressed: _done,
    //       child: const Text('Mark done'))),
    return const Placeholder();
  }
}
