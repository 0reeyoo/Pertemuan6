// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan6/main.dart';

void main() {
  testWidgets('Book List displays books', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BookApp());

    // Verify that the app title is displayed.
    expect(find.text('Book List'), findsWidgets);

    // Verify that at least one book is displayed.
    expect(
      find.text('Algorithms to Live By: The Computer Science of Human Decisions'),
      findsOneWidget,
    );

    // Verify that author names are displayed.
    expect(find.text('Brian Christian'), findsOneWidget);

    // Verify that multiple books are in the list.
    expect(find.byType(ListTile), findsWidgets);
  });

  testWidgets('Book List navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BookApp());

    // Tap on the first book.
    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();

    // Verify that the book detail page is displayed with proper formatting.
    expect(
      find.text('Title: Algorithms to Live By: The Computer Science of Human Decisions'),
      findsOneWidget,
    );
    expect(find.text('Author: Brian Christian'), findsOneWidget);
  });

  testWidgets('Read the book button exists', (WidgetTester tester) async {
    await tester.pumpWidget(const BookApp());

    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();

    expect(find.text('Read the book'), findsOneWidget);
    
    // Verify the back button exists too
    expect(find.text('Back'), findsOneWidget);
  });
}
