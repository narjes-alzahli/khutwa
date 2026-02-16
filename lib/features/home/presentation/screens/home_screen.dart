import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:khutwa/core/services/mock_step_service.dart';
import 'package:khutwa/l10n/app_localizations.dart';
import 'package:khutwa/features/stats/presentation/screens/stats_screen.dart';
import 'package:khutwa/features/community/presentation/screens/community_screen.dart';
import 'package:khutwa/features/profile/presentation/screens/profile_screen.dart';
import 'package:khutwa/core/widgets/app_background.dart';
import 'package:khutwa/core/widgets/app_button.dart';
import 'package:khutwa/core/theme/design_tokens.dart';
import 'package:khutwa/features/home/presentation/widgets/step_progress_ring.dart';
import 'package:khutwa/features/home/presentation/widgets/stat_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;
  final MockStepService _stepService = MockStepService();

  @override
  void initState() {
    super.initState();
    _stepService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      body: AppBackground(child: _buildCurrentScreen(l10n)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.analytics_outlined),
            activeIcon: const Icon(Icons.analytics),
            label: l10n.stats,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.people_outline),
            activeIcon: const Icon(Icons.people),
            label: l10n.community,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: l10n.profile,
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentScreen(AppLocalizations l10n) {
    switch (_currentIndex) {
      case 0:
        return _buildHomeContent(l10n);
      case 1:
        return const StatsScreen();
      case 2:
        return const CommunityScreen();
      case 3:
        return const ProfileScreen();
      default:
        return _buildHomeContent(l10n);
    }
  }

  Widget _buildHomeContent(AppLocalizations l10n) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Greeting
            Text(
              l10n.welcome,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            
            const SizedBox(height: AppSpacing.sectionGap),
            
            // Step Progress Ring
            Center(
              child: StepProgressRing(
                steps: _stepService.todaySteps,
                goal: _stepService.dailyGoalSteps,
                progress: _stepService.progress,
              ),
            ),
            
            const SizedBox(height: AppSpacing.sectionGap),
            
            // Stats Cards
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.directions_walk,
                    label: l10n.distance,
                    value: '${_stepService.todayDistance.toStringAsFixed(2)} ${l10n.km}',
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: StatCard(
                    icon: Icons.timer_outlined,
                    label: l10n.duration,
                    value: _formatDuration(_stepService.todayDuration),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.lg),
            
            StatCard(
              icon: Icons.local_fire_department_outlined,
              label: l10n.calories,
              value: '${_stepService.todayCalories}',
            ),
            
            const SizedBox(height: AppSpacing.sectionGap),
            
            // Start Walk Button (Figma-style hover scale + shadow)
            AppButton(
              onPressed: () => context.push('/tracking'),
              label: l10n.startWalk,
              icon: const Icon(Icons.directions_walk, size: 24, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }
}
