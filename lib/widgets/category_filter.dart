import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CategoryFilter extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String?> onChanged;

  const CategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: [
        _buildChip(context, 'all'),
        _buildChip(context, 'hike'),
        _buildChip(context, 'trek'),
      ],
    );
  }

  Widget _buildChip(BuildContext context, String category) {
    final isSelected = selectedCategory == category;
    return ChoiceChip(
      label: Text(category.toUpperCase()),
      selected: isSelected,
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surface,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) {
        onChanged(category == 'all' ? null : category);
      },
    );
  }
}
