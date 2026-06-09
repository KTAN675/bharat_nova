import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  // Brand Header
  static const TextStyle brandLogo = TextStyle(
    color: AppColors.primary,
    fontWeight: FontWeight.w900,
    fontSize: 20,
    letterSpacing: 1.5,
  );

  // Tab Styles
  static const TextStyle tabLabelSelected = TextStyle(
    color: AppColors.primary,
    fontWeight: FontWeight.w800,
    fontSize: 16,
    letterSpacing: 0.5,
  );

  static const TextStyle tabLabelUnselected = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w600,
    fontSize: 16,
    letterSpacing: 0.5,
  );

  // Post User Info
  static const TextStyle userName = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w800,
    fontSize: 16,
  );

  static const TextStyle userHandle = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w500,
    fontSize: 13.5,
  );

  static const TextStyle postTime = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w500,
    fontSize: 13.5,
  );

  static const TextStyle postLocation = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w500,
    fontSize: 12.5,
  );

  // Post Content Body
  static const TextStyle postBody = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 14.5,
    height: 1.45,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle readMoreText = TextStyle(
    color: AppColors.accentBlue,
    fontWeight: FontWeight.bold,
    fontSize: 14.5,
  );

  static const TextStyle repostHeader = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 12.5,
    fontWeight: FontWeight.w600,
  );

  // Reaction Bar
  static const TextStyle reactionCount = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // Quote Post Styles
  static const TextStyle quoteUserName = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w700,
    fontSize: 14,
  );

  static const TextStyle quotePostBody = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 13,
    height: 1.35,
    fontWeight: FontWeight.w400,
  );

  // Card Decoration
  static BoxDecoration postCardDecoration = BoxDecoration(
    color: AppColors.cardBackground,
    border: const Border(
      bottom: BorderSide(
        color: AppColors.divider,
        width: 6.0, // Thicker separation bar between main feed cards
      ),
    ),
  );

  static BoxDecoration quoteCardDecoration = BoxDecoration(
    color: AppColors.cardBackground,
    border: Border.all(color: AppColors.border, width: 0.8),
    borderRadius: BorderRadius.circular(12.0),
  );
}
