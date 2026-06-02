import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_task/main.dart';
import 'package:test_task/presentation/screens/onboarding_screen.dart';
import 'package:test_task/presentation/screens/main_screen.dart';

void main() {
  testWidgets('App starts with onboarding if not subscribed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isSubscribed: false));
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Добро пожаловать!'), findsOneWidget);
  });

  testWidgets('App starts with main screen if subscribed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(isSubscribed: true));
    expect(find.byType(MainScreen), findsOneWidget);
    expect(find.text('Главный экран'), findsOneWidget);
  });
}
