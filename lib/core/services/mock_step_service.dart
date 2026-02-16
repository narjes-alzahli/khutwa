import 'dart:math';

class MockStepService {
  static final MockStepService _instance = MockStepService._internal();
  factory MockStepService() => _instance;
  MockStepService._internal();

  // Mock data
  int _todaySteps = 0;
  double _todayDistance = 0.0; // in km
  Duration _todayDuration = Duration.zero;
  int _todayCalories = 0;

  // Daily goal
  static const int dailyGoal = 10000;

  // Getters
  int get todaySteps => _todaySteps;
  double get todayDistance => _todayDistance;
  Duration get todayDuration => _todayDuration;
  int get todayCalories => _todayCalories;
  int get dailyGoalSteps => dailyGoal;
  double get progress => (_todaySteps / dailyGoal).clamp(0.0, 1.0);

  // Initialize with random mock data
  void initialize() {
    final random = Random();
    _todaySteps = random.nextInt(8000) + 2000; // 2000-10000 steps
    _todayDistance = _todaySteps * 0.0008; // ~0.8m per step
    _todayDuration = Duration(minutes: random.nextInt(60) + 30);
    _todayCalories = (_todayDistance * 60).round(); // Rough estimate
  }

  // Simulate step increment (for tracking)
  void incrementSteps(int steps) {
    _todaySteps += steps;
    _todayDistance = _todaySteps * 0.0008;
    _todayCalories = (_todayDistance * 60).round();
  }

  // Get weekly data
  List<int> getWeeklySteps() {
    final random = Random();
    return List.generate(7, (index) => random.nextInt(8000) + 2000);
  }

  // Get monthly data
  List<int> getMonthlySteps() {
    final random = Random();
    return List.generate(30, (index) => random.nextInt(8000) + 2000);
  }

  // Reset daily stats
  void resetDaily() {
    _todaySteps = 0;
    _todayDistance = 0.0;
    _todayDuration = Duration.zero;
    _todayCalories = 0;
  }
}
