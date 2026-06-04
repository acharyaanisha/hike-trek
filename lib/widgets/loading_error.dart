import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'custom_button.dart';

class LoadingError extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const LoadingError({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 72, color: AppColors.error),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            if (onRetry != null)
              CustomButton(label: 'Retry', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
