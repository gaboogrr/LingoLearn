import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/progress_model.dart';
import '../../../data/repositories/progress_repository.dart';
import '../../../data/repositories/streak_repository.dart';
import '../../../providers/auth_provider.dart';
import '../../profile/screens/profile_screen.dart';
import '../../games/body_parts_cards/screens/body_parts_cards_screen.dart';
import '../../games/irregular_verbs_memory/screens/memory_game_screen.dart';
import '../../games/word_search/screens/word_search_screen.dart';
import '../widgets/game_card.dart';
import '../widgets/streak_badge.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _progressRepo = ProgressRepository();
  final _streakRepo = StreakRepository();

  int _streakCount = 0;
  Map<GameType, double> _completion = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userId = context.read<AuthProvider>().currentUser?.id;
    if (userId == null) return;

    final streak = await _streakRepo.getOrCreate(userId);
    final progressList = await _progressRepo.getAllForUser(userId);

    if (!mounted) return;
    setState(() {
      _streakCount = streak.currentStreak;
      _completion = {
        for (final p in progressList) p.gameType: p.completionRate,
      };
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadData,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '¡Hola, ${user?.displayName ?? ''}! 👋',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Nivel ${user?.level ?? 1} · ${user?.totalXp ?? 0} XP',
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StreakBadge(streakCount: _streakCount),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () async {
                          await Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const ProfileScreen()),
                          );
                          _loadData();
                        },
                        child: _Avatar(imagePath: user?.profileImagePath),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                sliver: _loading
                    ? const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(top: 60),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                )
                    : SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final columns =
                    constraints.crossAxisExtent > 900 ? 3 : 2;
                    return SliverGrid(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 18,
                        childAspectRatio: 0.82,
                      ),
                      delegate: SliverChildListDelegate([
                        GameCard(
                          title: 'Partes del Cuerpo',
                          subtitle: 'Juego de Tarjetas',
                          icon: Icons.accessibility_new_rounded,
                          color: AppColors.secondary,
                          completionRate:
                          _completion[GameType.bodyPartsCards] ?? 0,
                          isComingSoon: true,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                              const BodyPartsCardsScreen(),
                            ),
                          ),
                        ),
                        GameCard(
                          title: 'Verbos Irregulares',
                          subtitle: 'Memorama en inglés',
                          icon: Icons.style_rounded,
                          color: AppColors.primary,
                          completionRate: _completion[
                          GameType.irregularVerbsMemory] ??
                              0,
                          onTap: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                const MemoryGameScreen(),
                              ),
                            );
                            _loadData();
                          },
                        ),
                        GameCard(
                          title: 'Partes del Cuerpo',
                          subtitle: 'Sopa de Letras',
                          icon: Icons.grid_on_rounded,
                          color: const Color(0xFFCE82FF),
                          completionRate:
                          _completion[GameType.wordSearch] ?? 0,
                          isComingSoon: true,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const WordSearchScreen(),
                            ),
                          ),
                        ),
                      ]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String? imagePath;
  const _Avatar({this.imagePath});

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && File(imagePath!).existsSync();
    return CircleAvatar(
      radius: 24,
      backgroundColor: AppColors.primary.withOpacity(0.15),
      backgroundImage: hasImage ? FileImage(File(imagePath!)) : null,
      child: !hasImage
          ? const Icon(Icons.person_rounded, color: AppColors.primary)
          : null,
    );
  }
}