import 'package:flutter/material.dart';

class GameLoadingScreen extends StatelessWidget {
  final Widget Function() nextScreenBuilder;
  final String gameTitle;

  const GameLoadingScreen({
    super.key,
    required this.nextScreenBuilder,
    required this.gameTitle,
  });

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 1), () {
      if (context.mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => nextScreenBuilder()),
        );
      }
    });
    return Scaffold(
      body: Center(child: Text('Cargando $gameTitle...')),
    );
  }
}