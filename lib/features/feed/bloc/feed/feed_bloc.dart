import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/api_service.dart';
import '../../models/post_model.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final ApiService _apiService = ApiService();
  final int _limit = 10;

  FeedBloc() : super(const FeedState()) {
    on<FetchInitialFeed>(_onFetchInitialFeed);
    on<FetchMoreFeed>(_onFetchMoreFeed);
    on<RefreshFeed>(_onRefreshFeed);
    on<ToggleFeedLike>(_onToggleFeedLike);
    on<ToggleFeedBookmark>(_onToggleFeedBookmark);
  }

  Future<void> _onFetchInitialFeed(
    FetchInitialFeed event,
    Emitter<FeedState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      hasError: false,
      errorMessage: '',
      posts: const [],
      skip: 0,
      hasMore: true,
    ));

    try {
      final fetched = await _apiService.fetchPosts(limit: _limit, skip: 0);
      emit(state.copyWith(
        posts: fetched,
        isLoading: false,
        hasMore: fetched.length == _limit,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onFetchMoreFeed(
    FetchMoreFeed event,
    Emitter<FeedState> emit,
  ) async {
    if (state.isMoreLoading || !state.hasMore || state.isLoading) return;

    emit(state.copyWith(isMoreLoading: true));
    final nextSkip = state.skip + _limit;

    try {
      final fetched = await _apiService.fetchPosts(limit: _limit, skip: nextSkip);
      if (fetched.isEmpty) {
        emit(state.copyWith(
          isMoreLoading: false,
          hasMore: false,
        ));
      } else {
        final List<PostModel> updatedPosts = List.from(state.posts)..addAll(fetched);
        emit(state.copyWith(
          posts: updatedPosts,
          isMoreLoading: false,
          skip: nextSkip,
          hasMore: fetched.length == _limit,
        ));
      }
    } catch (_) {
      emit(state.copyWith(isMoreLoading: false));
    }
  }

  Future<void> _onRefreshFeed(
    RefreshFeed event,
    Emitter<FeedState> emit,
  ) async {
    try {
      final fetched = await _apiService.fetchPosts(limit: _limit, skip: 0);
      emit(state.copyWith(
        posts: fetched,
        skip: 0,
        hasMore: fetched.length == _limit,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onToggleFeedLike(
    ToggleFeedLike event,
    Emitter<FeedState> emit,
  ) {
    final List<PostModel> updatedPosts = state.posts.map((post) {
      if (post.id == event.postId) {
        final bool isCurrentlyLiked = post.likes % 2 == 1;
        return post.copyWith(
          likes: isCurrentlyLiked ? post.likes - 1 : post.likes + 1,
        );
      }
      return post;
    }).toList();

    emit(state.copyWith(posts: updatedPosts));
  }

  void _onToggleFeedBookmark(
    ToggleFeedBookmark event,
    Emitter<FeedState> emit,
  ) {
    final List<PostModel> updatedPosts = state.posts.map((post) {
      if (post.id == event.postId) {
        final bool isCurrentlyBookmarked = post.bookmarks % 2 == 1;
        return post.copyWith(
          bookmarks: isCurrentlyBookmarked ? post.bookmarks - 1 : post.bookmarks + 1,
        );
      }
      return post;
    }).toList();

    emit(state.copyWith(posts: updatedPosts));
  }
}
