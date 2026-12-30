import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/presentation/widgets/status_badge.dart';

void main() {
  testWidgets('StatusBadge menampilkan label status laporan', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: StatusBadge(status: 'Diproses')),
      ),
    );

    expect(find.text('Diproses'), findsOneWidget);
  });
}
