import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restoran_app/widgets/expandable_text.dart';

void main() {
  testWidgets('ExpandableText: tombol muncul saat overflow & toggle bekerja',
      (tester) async {
    const lorem = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.';
    // buat teks panjang
    final long = List.filled(10, lorem).join(' ');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: ExpandableText(long, trimLines: 2),
          ),
        ),
      ),
    );

    // ada tombol "Selengkapnya"
    expect(find.textContaining('Selengkapnya'), findsOneWidget);

    // toggle -> expanded
    await tester.tap(find.textContaining('Selengkapnya'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Lebih sedikit'), findsOneWidget);
  });
}
