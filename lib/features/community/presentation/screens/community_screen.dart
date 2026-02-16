import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khutwa/core/theme/app_theme.dart';
import 'package:khutwa/l10n/app_localizations.dart';

String _formatSteps(int n) => NumberFormat('#,###').format(n);

// --- Mock data ---

class _WalkPost {
  final String userName;
  final String timeAgo;
  final String caption;
  final bool hasAchievement; // green heart + highlight text
  final int durationMin;
  final double distanceKm;
  final int calories;
  final int steps;
  final int commentCount;
  final int shareCount;
  final int likeCount;

  const _WalkPost({
    required this.userName,
    required this.timeAgo,
    required this.caption,
    this.hasAchievement = false,
    required this.durationMin,
    required this.distanceKm,
    required this.calories,
    required this.steps,
    this.commentCount = 0,
    this.shareCount = 0,
    this.likeCount = 0,
  });
}

class _WalkingCircle {
  final String name;
  final String subtitle;
  final int memberCount;
  final bool isJoined; // My Circles vs Explore (join icon)

  const _WalkingCircle({
    required this.name,
    required this.subtitle,
    required this.memberCount,
    required this.isJoined,
  });
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  static const _posts = [
    _WalkPost(
      userName: 'Fatima Al-Said',
      timeAgo: '2h ago',
      caption: 'Beautiful morning walk along the beach! The weather was 🌄 perfect.',
      durationMin: 48,
      distanceKm: 5.2,
      calories: 312,
      steps: 6847,
      commentCount: 2,
      shareCount: 24,
      likeCount: 12,
    ),
    _WalkPost(
      userName: 'Aisha Mohammed',
      timeAgo: '5h ago',
      caption: 'Hit my weekly goal! Feeling accomplished',
      hasAchievement: true,
      durationMin: 52,
      distanceKm: 5.5,
      calories: 280,
      steps: 7200,
      commentCount: 5,
      shareCount: 8,
      likeCount: 18,
    ),
  ];

  static const _myCircles = [
    _WalkingCircle(
      name: 'Morning Walkers',
      subtitle: 'Early morning walking group',
      memberCount: 24,
      isJoined: true,
    ),
    _WalkingCircle(
      name: 'Weekend Warriors',
      subtitle: 'Weekend walking enthusiasts',
      memberCount: 18,
      isJoined: true,
    ),
  ];

  static const _exploreCircles = [
    _WalkingCircle(
      name: 'Beach Walkers',
      subtitle: 'Walking along the beach',
      memberCount: 32,
      isJoined: false,
    ),
    _WalkingCircle(
      name: 'Park Explorers',
      subtitle: 'Exploring parks together',
      memberCount: 45,
      isJoined: false,
    ),
  ];

  bool _isTimelineTab = true; // Timeline = true, Walking Circles = false
  final Set<int> _likedPostIndices = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.community),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: null,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 16),
            child: Center(
              child: Material(
                color: AppTheme.emeraldGreen,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('New post — coming soon')),
                    );
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(Icons.add, color: AppTheme.pearlWhite, size: 24),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Segmented tabs: Walking Circles | Timeline
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: _SegmentChip(
                      label: l10n.walkingCircles,
                      isSelected: !_isTimelineTab,
                      onTap: () => setState(() => _isTimelineTab = false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SegmentChip(
                      label: l10n.timeline,
                      isSelected: _isTimelineTab,
                      onTap: () => setState(() => _isTimelineTab = true),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _isTimelineTab
                  ? _TimelineContent(
                      l10n: l10n,
                      posts: _posts,
                      likedIndices: _likedPostIndices,
                      onLikeTap: (i) {
                        setState(() {
                          if (_likedPostIndices.contains(i)) {
                            _likedPostIndices.remove(i);
                          } else {
                            _likedPostIndices.add(i);
                          }
                        });
                      },
                    )
                  : _WalkingCirclesContent(
                      l10n: l10n,
                      myCircles: _myCircles,
                      exploreCircles: _exploreCircles,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  const _SegmentChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppTheme.emeraldGreen : AppTheme.desertSand,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.pearlWhite : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TimelineContent extends StatelessWidget {
  const _TimelineContent({
    required this.l10n,
    required this.posts,
    required this.likedIndices,
    required this.onLikeTap,
  });

  final AppLocalizations l10n;
  final List<_WalkPost> posts;
  final Set<int> likedIndices;
  final void Function(int i) onLikeTap;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: posts.length,
      itemBuilder: (context, i) => _TimelinePostCard(
        l10n: l10n,
        post: posts[i],
        isLiked: likedIndices.contains(i),
        onLikeTap: () => onLikeTap(i),
      ),
    );
  }
}

class _TimelinePostCard extends StatelessWidget {
  const _TimelinePostCard({
    required this.l10n,
    required this.post,
    required this.isLiked,
    required this.onLikeTap,
  });

  final AppLocalizations l10n;
  final _WalkPost post;
  final bool isLiked;
  final VoidCallback onLikeTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final likeCount = post.likeCount + (isLiked ? 1 : 0);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Author: name + time on one side, avatar on the other (RTL: avatar at start)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.userName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        post.timeAgo,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  backgroundColor: AppTheme.emeraldGreen.withOpacity(0.15),
                  child: Text(
                    post.userName.isNotEmpty ? post.userName[0] : '?',
                    style: const TextStyle(
                      color: AppTheme.emeraldGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Caption; optional achievement line with heart
            if (post.hasAchievement) ...[
              Row(
                children: [
                  Icon(Icons.favorite, size: 18, color: AppTheme.emeraldGreen),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      post.caption,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.emeraldGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ] else
              Text(post.caption, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
            // 2x2 metrics block (sand background)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.desertSand,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _MetricCell(icon: Icons.access_time, value: '${post.durationMin} min')),
                      Expanded(child: _MetricCell(icon: Icons.place_outlined, value: '${post.distanceKm.toStringAsFixed(1)} ${l10n.km}')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _MetricCell(icon: Icons.local_fire_department_outlined, value: '${post.calories} kcal')),
                      Expanded(child: _MetricCell(icon: Icons.directions_walk, value: _formatSteps(post.steps))),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Engagement: comment count, share count, like
            Row(
              children: [
                Icon(Icons.chat_bubble_outline, size: 20, color: Colors.grey[700]),
                const SizedBox(width: 4),
                Text('${post.commentCount}', style: theme.textTheme.bodyMedium),
                const SizedBox(width: 20),
                Icon(Icons.ios_share, size: 20, color: Colors.grey[700]),
                const SizedBox(width: 4),
                Text('${post.shareCount}', style: theme.textTheme.bodyMedium),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: onLikeTap,
                  child: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    size: 20,
                    color: isLiked ? Colors.red : Colors.grey[700],
                  ),
                ),
                const SizedBox(width: 4),
                Text('$likeCount', style: theme.textTheme.bodyMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCell extends StatelessWidget {
  const _MetricCell({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: AppTheme.emeraldGreen),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _WalkingCirclesContent extends StatelessWidget {
  const _WalkingCirclesContent({
    required this.l10n,
    required this.myCircles,
    required this.exploreCircles,
  });

  final AppLocalizations l10n;
  final List<_WalkingCircle> myCircles;
  final List<_WalkingCircle> exploreCircles;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.myCircles,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
          ),
          const SizedBox(height: 12),
          ...myCircles.map((c) => _CircleCard(l10n: l10n, circle: c)),
          const SizedBox(height: 24),
          Text(
            l10n.explore,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
          ),
          const SizedBox(height: 12),
          ...exploreCircles.map((c) => _CircleCard(l10n: l10n, circle: c)),
        ],
      ),
    );
  }
}

class _CircleCard extends StatelessWidget {
  const _CircleCard({required this.l10n, required this.circle});

  final AppLocalizations l10n;
  final _WalkingCircle circle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: circle.isJoined
                  ? AppTheme.desertSand
                  : AppTheme.emeraldGreen.withOpacity(0.2),
              child: Icon(
                circle.isJoined ? Icons.people_outline : Icons.person_add_alt_1,
                color: circle.isJoined ? Colors.black87 : AppTheme.emeraldGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    circle.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.people_outline, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${circle.memberCount} ${l10n.members}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                  Text(
                    circle.subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ),
            Material(
              color: AppTheme.emeraldGreen,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(circle.isJoined ? 'Open circle — coming soon' : 'Join circle — coming soon'),
                    ),
                  );
                },
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(Icons.people, color: AppTheme.pearlWhite, size: 22),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
