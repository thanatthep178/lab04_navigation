import 'package:flutter/material.dart';

// TODO(Step 3): Add `import '../models/task.dart';`
// TODO(Step 5): Add `import 'add_screen.dart';`
// TODO(Step 7): Add `import 'detail_screen.dart';`

/// S1: the start screen and the hub of the navigation map.
/// (This is what the `stful` snippet generates for the name HomeScreen.)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO(Step 3): Add the list field (it lives in State because it changes):
  //   final _tasks = [Task('Read T4 notes')];

  // TODO(Step 5): Add `Future<void> _openAdd() async { ... }` that
  //   awaits Navigator.push(context, MaterialPageRoute<Task>(
  //   builder: (_) => const AddScreen())), returns if `!mounted` or the
  //   task is null (back button), otherwise setState(() => _tasks.add(task)).

  // TODO(Step 7): Add `Future<void> _openDetail(Task t) async { ... }` that
  //   awaits Navigator.push(context, MaterialPageRoute<bool>(
  //   builder: (_) => DetailScreen(task: t))), returns if `!mounted` or
  //   `done != true`, otherwise setState(() => t.done = true).

  @override
  Widget build(BuildContext context) {
    // TODO(Step 3): Return a Scaffold with
    //   appBar: AppBar(title: const Text('Lab L4 · [ID]')),  // your student ID
    //   body: ListView(children: [
    //     for (final t in _tasks) ListTile(title: Text(t.title)),
    //   ]),
    // TODO(Step 5): Add to the Scaffold a floatingActionButton:
    //   FloatingActionButton(onPressed: _openAdd,
    //       child: const Icon(Icons.add)),
    // TODO(Step 7): Replace the ListTile with one that also has
    //   subtitle: Text(t.status) and onTap: () => _openDetail(t).
    return const Placeholder();
  }
}
