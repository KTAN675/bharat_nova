class PostModel {
  final int id;
  final String authorName;
  final String authorHandle;
  final String authorAvatar;
  final bool isVerified;
  final String location;
  final String timeAgo;
  final String bodyText;
  final List<String> imageUrls;
  final int likes;
  final int comments;
  final int reposts;
  final int views;
  final int bookmarks;
  final bool isRepostedByMe;
  final QuotePostModel? quotePost;

  PostModel({
    required this.id,
    required this.authorName,
    required this.authorHandle,
    required this.authorAvatar,
    required this.isVerified,
    required this.location,
    required this.timeAgo,
    required this.bodyText,
    required this.imageUrls,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.views,
    required this.bookmarks,
    required this.isRepostedByMe,
    this.quotePost,
  });

  PostModel copyWith({
    int? id,
    String? authorName,
    String? authorHandle,
    String? authorAvatar,
    bool? isVerified,
    String? location,
    String? timeAgo,
    String? bodyText,
    List<String>? imageUrls,
    int? likes,
    int? comments,
    int? reposts,
    int? views,
    int? bookmarks,
    bool? isRepostedByMe,
    QuotePostModel? quotePost,
  }) {
    return PostModel(
      id: id ?? this.id,
      authorName: authorName ?? this.authorName,
      authorHandle: authorHandle ?? this.authorHandle,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      isVerified: isVerified ?? this.isVerified,
      location: location ?? this.location,
      timeAgo: timeAgo ?? this.timeAgo,
      bodyText: bodyText ?? this.bodyText,
      imageUrls: imageUrls ?? this.imageUrls,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      reposts: reposts ?? this.reposts,
      views: views ?? this.views,
      bookmarks: bookmarks ?? this.bookmarks,
      isRepostedByMe: isRepostedByMe ?? this.isRepostedByMe,
      quotePost: quotePost ?? this.quotePost,
    );
  }

  // Factory constructor to create a PostModel from a raw API map (DummyJSON posts)
  // We'll pass in custom/randomized enrichment since raw API has plain text and user ids
  factory PostModel.fromJson(Map<String, dynamic> json, {
    required String authorName,
    required String authorHandle,
    required String authorAvatar,
    required bool isVerified,
    required String location,
    required String timeAgo,
    required List<String> imageUrls,
    required bool isRepostedByMe,
    QuotePostModel? quotePost,
  }) {
    // Reactions can be a map (in new DummyJSON) or a count
    int likesCount = 0;
    var reactionsData = json['reactions'];
    if (reactionsData is Map) {
      likesCount = (reactionsData['likes'] ?? 0) as int;
    } else if (reactionsData is int) {
      likesCount = reactionsData;
    } else {
      likesCount = 0;
    }

    return PostModel(
      id: json['id'] as int,
      authorName: authorName,
      authorHandle: authorHandle,
      authorAvatar: authorAvatar,
      isVerified: isVerified,
      location: location,
      timeAgo: timeAgo,
      bodyText: json['body'] as String,
      imageUrls: imageUrls,
      likes: likesCount,
      comments: (json['id'] as int) * 3 + 2, // dynamic mock counts
      reposts: (json['id'] as int) * 2 + 7,
      views: json['views'] as int? ?? ((json['id'] as int) * 12 + 10),
      bookmarks: (json['id'] as int) + 4,
      isRepostedByMe: isRepostedByMe,
      quotePost: quotePost,
    );
  }
}

class QuotePostModel {
  final String authorName;
  final String authorHandle;
  final String authorAvatar;
  final bool isVerified;
  final String timeAgo;
  final String bodyText;
  final String? thumbnailUrl;
  final int likes;
  final int comments;
  final int reposts;
  final int views;
  final int bookmarks;

  QuotePostModel({
    required this.authorName,
    required this.authorHandle,
    required this.authorAvatar,
    required this.isVerified,
    required this.timeAgo,
    required this.bodyText,
    this.thumbnailUrl,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.views,
    required this.bookmarks,
  });
}
