import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mechtasks/provider/list_provider.dart';

void main() {
  test('lists provider loads and adds', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // initial load (async) - call load directly to ensure deterministic behavior
    final notifier = container.read(listsProvider.notifier);
    await notifier.load();
    // now add
    await notifier.add('Xyz');
    final state = container.read(listsProvider);
    expect(state.asData!.value.any((l) => l.title == 'Xyz'), true);
  });
}
