import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:bharat_nova/core/constants/app_colors.dart';
import 'package:bharat_nova/core/constants/app_styles.dart';
import 'package:bharat_nova/features/feed/models/post_model.dart';
import 'post_react_bar.dart';

class QuotePostCard extends StatelessWidget {
  final QuotePostModel quotePost;

  const QuotePostCard({
    super.key,
    required this.quotePost,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10.0, bottom: 5.0),
      padding: const EdgeInsets.all(12.0),
      decoration: AppStyles.quoteCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author Header Row
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: CachedNetworkImage(
                  imageUrl: quotePost.authorAvatar,
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => const Icon(Icons.person, size: 24),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                quotePost.authorName,
                style: AppStyles.quoteUserName,
              ),
              if (quotePost.isVerified) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.verified,
                  size: 14,
                  color: AppColors.verifiedBlue,
                ),
              ],
              const Spacer(),
              Text(
                quotePost.timeAgo,
                style: AppStyles.postTime.copyWith(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Content Row (Thumbnail on Left, Text on Right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (quotePost.thumbnailUrl != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: CachedNetworkImage(
                    imageUrl: quotePost.thumbnailUrl!,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(color: Colors.white, width: 70, height: 70),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 70,
                      height: 70,
                      color: AppColors.divider,
                      child: const Icon(Icons.broken_image, size: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  quotePost.bodyText,
                  style: AppStyles.quotePostBody,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Small divider inside the quote card before its react bar
          const Divider(color: AppColors.divider, height: 1, thickness: 0.8),
          const SizedBox(height: 4),

          // Quote Post React Bar
          PostReactBar(
            likes: quotePost.likes,
            comments: quotePost.comments,
            reposts: quotePost.reposts,
            views: quotePost.views,
            bookmarks: quotePost.bookmarks,
            isLiked: false,
            isBookmarked: false,
            onLikePressed: () {}, // Handled statically for mock demonstration
            onCommentPressed: () {},
            onRepostPressed: () {},
            onBookmarkPressed: () {},
            onSharePressed: () {},
          ),
        ],
      ),
    );
  }
}
