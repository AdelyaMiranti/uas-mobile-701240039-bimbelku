import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bimbelku/main.dart';

void main() {
  testWidgets('BimbelKu app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    // Cek aplikasi ke-buka (ada MaterialApp & Scaffold)
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });
}