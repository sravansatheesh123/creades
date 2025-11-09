import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mechtasks/model/task_model.dart';
import 'package:mechtasks/widgets/task_tile.dart';


void main() {
  testWidgets('toggle completion updates checkbox', (WidgetTester tester) async {
    final t = TaskModel(id: 1, listId: 1, title: 'A');
    bool toggled = false;
    await tester.pumpWidget(MaterialApp(home: TaskTile(task: t, onToggle: () { toggled = true; }, onTap: () {}, onDelete: () {})));
    expect(find.byType(Checkbox), findsOneWidget);
    await tester.tap(find.byType(Checkbox));
    expect(toggled, true);
  });
}
