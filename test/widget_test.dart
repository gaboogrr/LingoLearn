// Test básico de humo: verifica que la app arranca sin errores
// y que el AuthGate muestra la pantalla de carga inicial mientras
// se resuelve el auto-login.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:lingo_learn/app.dart';
import 'package:lingo_learn/providers/auth_provider.dart';
import 'package:lingo_learn/providers/streak_provider.dart';
import 'package:lingo_learn/providers/user_provider.dart';

void main() {
  testWidgets('La app arranca y muestra el loading inicial', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => StreakProvider()),
          ChangeNotifierProvider(create: (_) => UserProvider()),
        ],
        child: const LinguaQuestApp(),
      ),
    );

    // Antes de resolver tryAutoLogin, el AuthGate muestra un spinner
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}