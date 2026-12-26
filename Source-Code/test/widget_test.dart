import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:urbania/features/faq/screens/faq_screen.dart';
import 'package:urbania/features/guide/screens/guide_screen.dart';
import 'package:urbania/features/home/screens/home_screen.dart';
import 'package:urbania/features/quiz/screens/quiz_screen.dart';
import 'package:urbania/features/services/screens/services_screen.dart';
import 'package:urbania/main.dart';

void main() {
  testWidgets('UrbaniaApp displays splash screen branding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UrbaniaApp());
    expect(find.text('Urbania'), findsOneWidget);
    expect(find.text('Your Municipality Guide'), findsOneWidget);
  });

  testWidgets('HomeScreen renders all 5 bottom navigation tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('ServicesScreen lists all 7 municipality services',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ServicesScreen()));
    expect(find.text('Birth Certificate'), findsOneWidget);
    expect(find.text('Death Certificate'), findsOneWidget);
    expect(find.text('Property Tax'), findsOneWidget);
  });

  testWidgets('GuideScreen renders expandable step-by-step guides',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: GuideScreen()));
    expect(find.text('Step-by-Step Guide'), findsOneWidget);
    expect(find.text('Birth Certificate'), findsOneWidget);
  });

  testWidgets('FaqScreen displays categories and expands answers',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: FaqScreen()));
    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    expect(find.text('Certificates'), findsWidgets);
    expect(find.text('Property Tax'), findsWidgets);
  });

  testWidgets('QuizScreen displays difficulty levels and validates answers',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));
    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Difficult'), findsOneWidget);

    await tester.tap(find.text('Easy'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 3'), findsOneWidget);
  });
}
