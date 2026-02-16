import 'dart:async';
import 'dart:math';

class MockTrackingService {
  static final MockTrackingService _instance = MockTrackingService._internal();
  factory MockTrackingService() => _instance;
  MockTrackingService._internal();

  bool _isTracking = false;
  Timer? _timer;
  Duration _elapsed = Duration.zero;
  double _distance = 0.0; // in km
  final List<Map<String, double>> _route = [];
  bool _hideMap = false;

  // Stream controllers
  final _elapsedController = StreamController<Duration>.broadcast();
  final _distanceController = StreamController<double>.broadcast();
  final _routeController = StreamController<List<Map<String, double>>>.broadcast();

  // Getters
  bool get isTracking => _isTracking;
  Duration get elapsed => _elapsed;
  double get distance => _distance;
  List<Map<String, double>> get route => List.unmodifiable(_route);
  bool get hideMap => _hideMap;

  // Streams
  Stream<Duration> get elapsedStream => _elapsedController.stream;
  Stream<double> get distanceStream => _distanceController.stream;
  Stream<List<Map<String, double>>> get routeStream => _routeController.stream;

  // Start tracking
  Future<void> startTracking() async {
    if (_isTracking) return;

    _isTracking = true;
    _elapsed = Duration.zero;
    _distance = 0.0;
    _route.clear();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _elapsed = Duration(seconds: _elapsed.inSeconds + 1);
      _elapsedController.add(_elapsed);

      // Simulate distance increment (roughly 1.2 m/s walking speed)
      final random = Random();
      _distance += (random.nextDouble() * 0.001 + 0.001); // 1-2 m per second
      _distanceController.add(_distance);

      // Simulate GPS point (Muscat, Oman area)
      final lat = 23.5880 + (random.nextDouble() - 0.5) * 0.01;
      final lng = 58.3829 + (random.nextDouble() - 0.5) * 0.01;
      _route.add({'lat': lat, 'lng': lng});
      _routeController.add(List.unmodifiable(_route));
    });
  }

  // Stop tracking
  Future<Map<String, dynamic>> stopTracking() async {
    _isTracking = false;
    _timer?.cancel();
    _timer = null;

    final summary = {
      'duration': _elapsed,
      'distance': _distance,
      'steps': (_distance * 1250).round(), // Rough estimate
      'calories': (_distance * 60).round(),
      'route': List.unmodifiable(_route),
    };

    return summary;
  }

  // Toggle map visibility
  void toggleMapVisibility() {
    _hideMap = !_hideMap;
  }

  // Dispose
  void dispose() {
    _timer?.cancel();
    _elapsedController.close();
    _distanceController.close();
    _routeController.close();
  }
}
