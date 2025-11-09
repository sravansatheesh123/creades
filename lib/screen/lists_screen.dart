import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mechtasks/screen/search_screen.dart';
import 'package:mechtasks/screen/settings_screen.dart';
import '../provider/list_provider.dart';
import 'tasks_screen.dart';

class ListsScreen extends ConsumerWidget {
  const ListsScreen({Key? key}) : super(key: key);

  void _showCreateDialog(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Create list'),
        content: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'List title')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final title = ctrl.text.trim();
              if (title.isNotEmpty) {
                ref.read(listsProvider.notifier).add(title);
                Navigator.pop(context);
              }
            },
            child: const Text('Create'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listsState = ref.watch(listsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lists'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          )
        ],
      ),
      body: listsState.when(
        data: (lists) {
          if (lists.isEmpty) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('No lists yet', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: () => _showCreateDialog(context, ref), child: const Text('Create first list'))
              ]),
            );
          }
          return ListView.separated(
            itemCount: lists.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, idx) {
              final l = lists[idx];
              return ListTile(
                title: Text(l.title),
                subtitle: Text('Created ${l.createdAt.toLocal()}'),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TasksScreen(list: l))),
                trailing: PopupMenuButton<String>(
                  onSelected: (v) {
                    if (v == 'rename') {
                      final ctrl = TextEditingController(text: l.title);
                      showDialog(context: context, builder: (_) => AlertDialog(
                        title: const Text('Rename'),
                        content: TextField(controller: ctrl),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                          ElevatedButton(onPressed: () {
                            final nt = ctrl.text.trim();
                            if (nt.isNotEmpty) {
                              ref.read(listsProvider.notifier).rename(l.id!, nt);
                              Navigator.pop(context);
                            }
                          }, child: const Text('Save'))
                        ],
                      ));
                    } else if (v == 'delete') {
                      showDialog(context: context, builder: (_) => AlertDialog(
                        title: const Text('Delete list?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('No')),
                          ElevatedButton(onPressed: () {
                            ref.read(listsProvider.notifier).delete(l.id!);
                            Navigator.pop(context);
                          }, child: const Text('Yes'))
                        ],
                      ));
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'rename', child: Text('Rename')),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, ref),
        child: const Icon(Icons.add),
        tooltip: 'Create list',
      ),
    );
  }
}
