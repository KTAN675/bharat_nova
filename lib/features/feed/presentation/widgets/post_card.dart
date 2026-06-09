import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bharat_nova/core/constants/app_colors.dart';
import 'package:bharat_nova/core/constants/app_styles.dart';
import 'package:bharat_nova/features/feed/models/post_model.dart';
import 'package:bharat_nova/features/feed/bloc/feed/feed_bloc.dart';
import 'package:bharat_nova/features/feed/bloc/feed/feed_event.dart';
import 'post_image_carousel.dart';
import 'post_react_bar.dart';
import 'quote_post_card.dart';
import 'package:share_plus/share_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({
    super.key,
    required this.post,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isExpanded = false;
  static const int _characterLimit = 160;

  @override
  Widget build(BuildContext context) {
    final feedBloc = BlocProvider.of<FeedBloc>(context);

    // Dynamic mock state for likes/bookmarks based on counts
    final isLiked = widget.post.likes % 2 == 1; 
    final isBookmarked = widget.post.bookmarks % 2 == 1;

    // Expandable text logic
    final bool canExpand = widget.post.bodyText.length > _characterLimit;
    final String displayText = _isExpanded || !canExpand
        ? widget.post.bodyText
        : '${widget.post.bodyText.substring(0, _characterLimit)}...';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: AppStyles.postCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Repost Header (e.g. 🔄 You Reposted)
          if (widget.post.isRepostedByMe) ...[
            Row(
              children: [
                const Icon(
                  Icons.repeat_rounded,
                  size: 14,
                  color: AppColors.textLight,
                ),
                const SizedBox(width: 6),
                Text(
                  'You Reposted',
                  style: AppStyles.repostHeader,
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],

          // User Info Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Avatar
              ClipRRect(
                borderRadius: BorderRadius.circular(24.0),
                child: CachedNetworkImage(
                  imageUrl: widget.post.authorAvatar,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => const Icon(
                    Icons.account_circle,
                    size: 48,
                    color: AppColors.textLight,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // User details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and Verification Badge
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            widget.post.authorName,
                            style: AppStyles.userName,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (widget.post.isVerified) ...[
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.verified,
                            size: 16,
                            color: AppColors.verifiedBlue,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),

                    // Handle/Username
                    Text(
                      widget.post.authorHandle,
                      style: AppStyles.userHandle,
                    ),
                    const SizedBox(height: 3),

                    // Location Info (e.g. 📍 Mumbai, India)
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 13,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          widget.post.location,
                          style: AppStyles.postLocation,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Timeago & More Menu
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    widget.post.timeAgo,
                    style: AppStyles.postTime,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(
                      Icons.more_vert,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Post Text Body
          GestureDetector(
            onTap: canExpand
                ? () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  }
                : null,
            child: RichText(
              text: TextSpan(
                style: AppStyles.postBody,
                children: [
                  TextSpan(text: displayText),
                  if (canExpand) ...[
                    const TextSpan(text: ' '),
                    TextSpan(
                      text: _isExpanded ? 'Read Less' : 'Read More',
                      style: AppStyles.readMoreText,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Quote Post Card (if present and main image is present, render it here above the image card)
          if (widget.post.quotePost != null && widget.post.imageUrls.isNotEmpty) ...[
            QuotePostCard(quotePost: widget.post.quotePost!),
            const SizedBox(height: 12),
          ],

          // Image + Reaction Card (if images present)
          if (widget.post.imageUrls.isNotEmpty) ...[
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 10,
                    spreadRadius: 1.5,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: const Color(0xFFE2E8F0),
                  width: 0.8,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PostImageCarousel(
                    imageUrls: widget.post.imageUrls,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15.0),
                      topRight: Radius.circular(15.0),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 12.0),
                    child: PostReactBar(
                      likes: widget.post.likes,
                      comments: widget.post.comments,
                      reposts: widget.post.reposts,
                      views: widget.post.views,
                      bookmarks: widget.post.bookmarks,
                      isLiked: isLiked,
                      isBookmarked: isBookmarked,
                      onLikePressed: () => feedBloc.add(ToggleFeedLike(widget.post.id)),
                      onBookmarkPressed: () => feedBloc.add(ToggleFeedBookmark(widget.post.id)),
                      onCommentPressed: () => _showCommentBottomSheet(context),
                      onRepostPressed: () {},
                      onSharePressed: () => Share.share('Testing for Bharat Nova App: ${widget.post.bodyText}'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ] else ...[
            // Quote Post Card (if present and no main image)
            if (widget.post.quotePost != null) ...[
              QuotePostCard(quotePost: widget.post.quotePost!),
              const SizedBox(height: 12),
            ],

            // Divider before react bar
            const Divider(
              color: AppColors.divider,
              height: 1,
              thickness: 1,
            ),

            // Regular Reaction Bar at bottom of card
            PostReactBar(
              likes: widget.post.likes,
              comments: widget.post.comments,
              reposts: widget.post.reposts,
              views: widget.post.views,
              bookmarks: widget.post.bookmarks,
              isLiked: isLiked,
              isBookmarked: isBookmarked,
              onLikePressed: () => feedBloc.add(ToggleFeedLike(widget.post.id)),
              onBookmarkPressed: () => feedBloc.add(ToggleFeedBookmark(widget.post.id)),
              onCommentPressed: () => _showCommentBottomSheet(context),
              onRepostPressed: () {},
              onSharePressed: () => Share.share('Testing for Bharat Nova App: ${widget.post.bodyText}'),
            ),
          ],
        ],
      ),
    );
  }

  void _showCommentBottomSheet(BuildContext context) {
    final TextEditingController commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.0),
                topRight: Radius.circular(24.0),
              ),
            ),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Post a comment',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                      color: AppColors.textLight,
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: CachedNetworkImageProvider(widget.post.authorAvatar),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.post.authorName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.post.bodyText,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: commentController,
                  autofocus: true,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Write your comment...',
                    hintStyle: const TextStyle(color: AppColors.textLight),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.divider),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final commentText = commentController.text.trim();
                    if (commentText.isNotEmpty) {
                      Navigator.pop(context);
                      Fluttertoast.showToast(
                        msg: 'Comment posted successfully!',
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.green[700],
                        textColor: Colors.white,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Post Comment',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
