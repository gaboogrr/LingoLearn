import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/streak_week_bar.dart';
import '../../../data/models/progress_model.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/streak_provider.dart';
import '../../../providers/user_provider.dart';
import '../../profile/screens/profile_screen.dart';
import '../widgets/game_card.dart';
import '../../games/shared/screens/game_loading_screen.dart';
import '../../games/irregular_verbs_memory/screens/memory_game_screen.dart';
import 'dart:io';
import '../../games/body_parts_cards/screens/body_parts_cards_screen.dart';
import '../../games/word_search/screens/word_search_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _loadData();
    }
  }

  Future<void> _loadData() async {
    final userId = context.read<AuthProvider>().currentUser?.id;
    if (userId == null) return;
    await context.read<StreakProvider>().load(userId);
    if (!mounted) return;
    await context.read<UserProvider>().loadProgress(userId);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final streakProvider = context.watch<StreakProvider>();
    final userProvider = context.watch<UserProvider>();
    final user = auth.currentUser;

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _DashboardHeader(
                displayName: user.displayName,
                level: user.level,
                totalXp: user.totalXp,
                profileImagePath: user.profileImagePath,
                onProfileTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
              if (streakProvider.isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                StreakWeekBar(
                  weekActivity: streakProvider.weekActivity,
                  currentStreak: streakProvider.currentStreak,
                ),
              const SizedBox(height: 28),
              const Text(
                'Tus juegos',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 14),
              GameCard(
                title: 'Partes del Cuerpo',
                subtitle: 'El juego de tarjetas',
                icon: Icons.accessibility_new_rounded,
                color: AppColors.secondary,
                completionRate: userProvider
                    .progressFor(GameType.bodyPartsCards)
                    ?.completionRate ??
                    0,
                status: GameCardStatus.available,
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const BodyPartsCardsScreen()),
                  );
                  if (!mounted) return;
                  _loadData();
                },
              ),
              const SizedBox(height: 14),
              GameCard(
                title: 'Verbos Irregulares',
                subtitle: 'Memorama en inglés',
                icon: Icons.style_rounded,
                color: AppColors.primary,
                completionRate: userProvider
                    .progressFor(GameType.irregularVerbsMemory)
                    ?.completionRate ??
                    0,
                status: GameCardStatus.available,
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const GameLoadingScreen(
                        nextScreenBuilder: MemoryGameScreen.new,
                        gameTitle: 'Verbos Irregulares',
                      ),
                    ),
                  );
                  if (!mounted) return;
                  _loadData();
                },
              ),
              const SizedBox(height: 14),
              GameCard(
                title: 'Partes del Cuerpo',
                subtitle: 'Sopa de letras',
                icon: Icons.grid_on_rounded,
                color: AppColors.warning,
                completionRate: userProvider
                    .progressFor(GameType.wordSearch)
                    ?.completionRate ??
                    0,
                status: GameCardStatus.available,
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const WordSearchScreen()),
                  );
                  if (!mounted) return;
                  _loadData();
                },
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  final String displayName;
  final int level;
  final int totalXp;
  final String? profileImagePath;
  final VoidCallback onProfileTap;

  const _DashboardHeader({
    required this.displayName,
    required this.level,
    required this.totalXp,
    required this.profileImagePath,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Hola, $displayName! 👋',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Nivel $level · $totalXp XP',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onProfileTap,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primary.withOpacity(0.15),
            backgroundImage: profileImagePath != null
                ? FileImage(_safeFile(profileImagePath!))
                : null,
            child: profileImagePath == null
                ? const Icon(Icons.person_rounded,
                color: AppColors.primary, size: 28)
                : null,
          ),
        ),
      ],
    );
  }
}

// Helper para evitar import directo de dart:io en el widget principal
// (se resuelve realmente en profile usando File; aquí solo referencia)

File _safeFile(String path) => File(path);