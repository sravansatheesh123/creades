import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/list_provider.dart';
import '../widgets/task_tile.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);
  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search by title or tag'),
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: _q.isEmpty ? const Center(child: Text('Type to search')) : FutureBuilder(
            future: ref.read(taskRepoProvider).searchTasks(_q),
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) return const Center(child: CircularProgressIndicator());
              if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
              final list = snapshot.data as List;
              if (list.isEmpty) return const Center(child: Text('No results'));
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, idx) {
                  final t = list[idx];
                  return ListTile(title: Text(t.title), subtitle: Text(t.tags.join(', ')));
                },
              );
            },
          ),
        )
      ]),
    );
  }
}
