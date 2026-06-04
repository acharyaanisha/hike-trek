import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/hiking_place_model.dart';

class PlaceDetailsScreen extends StatelessWidget {
  final HikingPlaceModel place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(place.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (place.images.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  place.images.first,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              place.category.toUpperCase(),
              style: const TextStyle(
                color: AppColors.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              place.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            _InfoTile(
              icon: Icons.timer,
              label: 'Duration',
              value: place.duration,
            ),
            _InfoTile(
              icon: Icons.square_foot,
              label: 'Distance',
              value: '${place.distance} km',
            ),
            _InfoTile(
              icon: Icons.terrain,
              label: 'Difficulty',
              value: place.difficulty,
            ),
            _InfoTile(
              icon: Icons.trending_up,
              label: 'Elevation',
              value: '${place.elevation} m',
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _ActionChip(
                  label: place.isSaved ? 'Saved' : 'Save',
                  icon: Icons.bookmark,
                  active: place.isSaved,
                ),
                const SizedBox(width: 12),
                _ActionChip(
                  label: place.isCompleted ? 'Completed' : 'Mark completed',
                  icon: Icons.check_circle,
                  active: place.isCompleted,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'How to Explore',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Follow the map markers to reach the trailhead, bring a water bottle, and enjoy the scenery while staying safe.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text('$label: $value', style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;

  const _ActionChip({
    required this.label,
    required this.icon,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: active
            ? AppColors.primary.withValues(alpha: 0.15)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: active ? AppColors.primary : AppColors.textSecondary,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: active ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
