import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:khutwa/core/services/mock_tracking_service.dart';
import 'package:khutwa/core/widgets/app_background.dart';
import 'package:khutwa/l10n/app_localizations.dart';

class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key});

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  final MockTrackingService _trackingService = MockTrackingService();
  bool _isTracking = false;

  @override
  void dispose() {
    _trackingService.dispose();
    super.dispose();
  }

  Future<void> _startTracking() async {
    await _trackingService.startTracking();
    setState(() => _isTracking = true);
  }

  Future<void> _stopTracking() async {
    final summary = await _trackingService.stopTracking();
    setState(() => _isTracking = false);

    if (mounted) {
      _showSummaryDialog(summary);
    }
  }

  void _showSummaryDialog(Map<String, dynamic> summary) {
    final l10n = AppLocalizations.of(context)!;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Walk Summary'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${l10n.duration}: ${_formatDuration(summary['duration'])}'),
            const SizedBox(height: 8),
            Text('${l10n.distance}: ${summary['distance'].toStringAsFixed(2)} ${l10n.km}'),
            const SizedBox(height: 8),
            Text('${l10n.todaySteps}: ${summary['steps']}'),
            const SizedBox(height: 8),
            Text('${l10n.calories}: ${summary['calories']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.pop();
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return '${hours}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '${minutes}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Tracking'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        actions: [
          StreamBuilder<Duration>(
            stream: _trackingService.elapsedStream,
            initialData: Duration.zero,
            builder: (context, snapshot) {
              if (!_isTracking) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    _formatDuration(snapshot.data ?? Duration.zero),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: AppBackground(
        child: Column(
          children: [
            // Map placeholder
          Expanded(
            child: Container(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.map_outlined,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Map View',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'GPS tracking will be displayed here',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Stats and controls
          Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Distance
                StreamBuilder<double>(
                  stream: _trackingService.distanceStream,
                  initialData: 0.0,
                  builder: (context, snapshot) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          context,
                          Icons.straighten,
                          l10n.distance,
                          '${snapshot.data!.toStringAsFixed(2)} ${l10n.km}',
                        ),
                        _buildStatItem(
                          context,
                          Icons.local_fire_department,
                          l10n.calories,
                          '${(snapshot.data! * 60).round()}',
                        ),
                      ],
                    );
                  },
                ),
                
                const SizedBox(height: 24),
                
                // Privacy toggle
                SwitchListTile(
                  title: Text(_trackingService.hideMap ? l10n.showMap : l10n.hideMap),
                  value: _trackingService.hideMap,
                  onChanged: (value) {
                    _trackingService.toggleMapVisibility();
                    setState(() {});
                  },
                ),
                
                const SizedBox(height: 16),
                
                // Start/Stop button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isTracking ? _stopTracking : _startTracking,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: _isTracking
                          ? Colors.red
                          : Theme.of(context).colorScheme.primary,
                    ),
                    child: Text(
                      _isTracking ? l10n.stopWalk : l10n.startWalk,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Column(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
