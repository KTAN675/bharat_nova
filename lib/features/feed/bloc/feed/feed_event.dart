import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object?> get props => [];
}

class FetchInitialFeed extends FeedEvent {
  const FetchInitialFeed();
}

class FetchMoreFeed extends FeedEvent {
  const FetchMoreFeed();
}

class RefreshFeed extends FeedEvent {
  const RefreshFeed();
}

class ToggleFeedLike extends FeedEvent {
  final int postId;

  const ToggleFeedLike(this.postId);

  @override
  List<Object?> get props => [postId];
}

class ToggleFeedBookmark extends FeedEvent {
  final int postId;

  const ToggleFeedBookmark(this.postId);

  @override
  List<Object?> get props => [postId];
}
