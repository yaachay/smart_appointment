import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_appointment/features/home/domain/models/home_menu.dart';
import 'package:smart_appointment/features/home/presentation/widgets/menu_btn.dart';

void main() {
  testWidgets('shows the menu icon and invokes its action when tapped', (
    tester,
  ) async {
    var tapped = false;
    final menu = HomeMenu(
      icon: Icons.event_note_outlined,
      label: 'Appointments',
      onPressed: () => tapped = true,
    );

    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: MenuBtn(menu))),
    );

    expect(find.byIcon(Icons.event_note_outlined), findsOneWidget);
    await tester.tap(find.text('Appointments'));
    expect(tapped, isTrue);
  });
}
