import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:khutwa/core/services/mock_step_service.dart';
import 'package:khutwa/l10n/app_localizations.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final MockStepService _stepService = MockStepService();
  bool _isWeekly = true;

  @override
  void initState() {
    super.initState();
    _stepService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final data = _isWeekly ? _stepService.getWeeklySteps() : _stepService.getMonthlySteps();
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.stats),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Toggle buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => setState(() => _isWeekly = true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isWeekly
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        foregroundColor: _isWeekly
                            ? Colors.white
                            : Theme.of(context).colorScheme.primary,
                      ),
                      child: Text(l10n.weeklyProgress),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => setState(() => _isWeekly = false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: !_isWeekly
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        foregroundColor: !_isWeekly
                            ? Colors.white
                            : Theme.of(context).colorScheme.primary,
                      ),
                      child: Text(l10n.monthlyProgress),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Chart
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    height: 300,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: false),
                        titlesData: FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: data.asMap().entries.map((e) {
                              return FlSpot(e.key.toDouble(), e.value.toDouble());
                            }).toList(),
                            isCurved: true,
                            color: Theme.of(context).colorScheme.primary,
                            barWidth: 3,
                            dotData: FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.1),
                            ),
                          ),
                        ],
                        minY: 0,
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Achievements section
              Text(
                l10n.achievements,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              
              const SizedBox(height: 16),
              
              // Achievement cards
              _buildAchievementCard(
                context,
                Icons.emoji_events,
                'First Steps',
                'Completed your first walk',
                true,
              ),
              _buildAchievementCard(
                context,
                Icons.local_fire_department,
                '7 Day Streak',
                'Walked 7 days in a row',
                false,
              ),
              _buildAchievementCard(
                context,
                Icons.star,
                '10K Steps',
                'Reached 10,000 steps in a day',
                true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    bool unlocked,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: unlocked
                ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                : Colors.grey.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: unlocked
                ? Theme.of(context).colorScheme.primary
                : Colors.grey,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: unlocked ? null : Colors.grey,
              ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: unlocked ? null : Colors.grey,
          ),
        ),
        trailing: unlocked
            ? Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
              )
            : const Icon(Icons.lock, color: Colors.grey),
      ),
    );
  }
}
