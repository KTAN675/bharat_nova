import 'package:equatable/equatable.dart';
import '../../models/post_model.dart';

class FeedState extends Equatable {
  final List<PostModel> posts;
  final bool isLoading;
  final bool isMoreLoading;
  final bool hasError;
  final String errorMessage;
  final bool hasMore;
  final int skip;

  const FeedState({
    this.posts = const [],
    this.isLoading = false,
    this.isMoreLoading = false,
    this.hasError = false,
    this.errorMessage = '',
    this.hasMore = true,
    this.skip = 0,
  });

  FeedState copyWith({
    List<PostModel>? posts,
    bool? isLoading,
    bool? isMoreLoading,
    bool? hasError,
    String? errorMessage,
    bool? hasMore,
    int? skip,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isMoreLoading: isMoreLoading ?? this.isMoreLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      hasMore: hasMore ?? this.hasMore,
      skip: skip ?? this.skip,
    );
  }

  @override
  List<Object?> get props => [
        posts,
        isLoading,
        isMoreLoading,
        hasError,
        errorMessage,
        hasMore,
        skip,
      ];
}
