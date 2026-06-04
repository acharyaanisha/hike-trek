import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/hiking_place_model.dart';

class PlaceCard extends StatelessWidget {
  final HikingPlaceModel place;
  final VoidCallback onTap;
  final VoidCallback onToggleSaved;
  final VoidCallback onToggleCompleted;

  const PlaceCard({
    super.key,
    required this.place,
    required this.onTap,
    required this.onToggleSaved,
    required this.onToggleCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: SizedBox(
                height: 170,
                width: double.infinity,
                child: place.images.isNotEmpty
                    ? Image.network(place.images.first, fit: BoxFit.cover)
                    : Container(color: AppColors.border),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          place.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: place.category == 'hike'
                              ? AppColors.primary.withOpacity(0.14)
                              : AppColors.secondary.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          place.category.toUpperCase(),
                          style: TextStyle(
                            color: place.category == 'hike'
                                ? AppColors.primary
                                : AppColors.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    place.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _FeatureChip(
                        icon: Icons.terrain,
                        label: place.difficulty,
                      ),
                      const SizedBox(width: 8),
                      _FeatureChip(icon: Icons.timer, label: place.duration),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 18,
                            color: AppColors.warning,
                          ),
                          const SizedBox(width: 4),
                          Text(place.rating.toStringAsFixed(1)),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              place.isSaved
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: AppColors.saved,
                            ),
                            onPressed: onToggleSaved,
                          ),
                          IconButton(
                            icon: Icon(
                              place.isCompleted
                                  ? Icons.check_circle
                                  : Icons.check_circle_outline,
                              color: AppColors.primary,
                            ),
                            onPressed: onToggleCompleted,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondary),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
