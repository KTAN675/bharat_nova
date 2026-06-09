import 'package:flutter/material.dart';
import 'package:bharat_nova/core/constants/app_colors.dart';
import 'package:bharat_nova/core/constants/app_styles.dart';

class PostReactBar extends StatelessWidget {
  final int likes;
  final int comments;
  final int reposts;
  final int views;
  final int bookmarks;
  final bool isLiked;
  final bool isBookmarked;
  
  final VoidCallback onLikePressed;
  final VoidCallback? onCommentPressed;
  final VoidCallback? onRepostPressed;
  final VoidCallback? onBookmarkPressed;
  final VoidCallback? onSharePressed;

  const PostReactBar({
    super.key,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.views,
    required this.bookmarks,
    this.isLiked = false,
    this.isBookmarked = false,
    required this.onLikePressed,
    this.onCommentPressed,
    this.onRepostPressed,
    this.onBookmarkPressed,
    this.onSharePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Likes (Heart)
          _buildReactItem(
            icon: isLiked ? Icons.favorite : Icons.favorite_border,
            color: isLiked ? Colors.red : AppColors.iconColor,
            count: likes.toString(),
            onTap: onLikePressed,
          ),

          // Comments (Message)
          _buildReactItem(
            icon: Icons.chat_bubble_outline_rounded,
            color: AppColors.iconColor,
            count: comments.toString(),
            onTap: onCommentPressed,
          ),

          // Reposts (Loop)
          _buildReactItem(
            icon: Icons.repeat_rounded,
            color: AppColors.iconColor,
            count: reposts.toString(),
            onTap: onRepostPressed,
          ),

          // Views (Eye)
          _buildReactItem(
            icon: Icons.visibility_outlined,
            color: AppColors.iconColor,
            count: views.toString(),
            onTap: null, // Read-only view metric
          ),

          // Bookmark (Save)
          _buildReactItem(
            icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border_rounded,
            color: isBookmarked ? Colors.amber[700]! : AppColors.iconColor,
            count: bookmarks.toString(),
            onTap: onBookmarkPressed,
          ),

          // Share (Share Text)
          GestureDetector(
            onTap: onSharePressed,
            behavior: HitTestBehavior.opaque,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.share_outlined,
                  size: 17,
                  color: AppColors.iconColor,
                ),
                SizedBox(width: 5),
                Text(
                  'Share',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReactItem({
    required IconData icon,
    required Color color,
    required String count,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 17,
            color: color,
          ),
          const SizedBox(width: 5),
          Text(
            count,
            style: AppStyles.reactionCount,
          ),
        ],
      ),
    );
  }
}
