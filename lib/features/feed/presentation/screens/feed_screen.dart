import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bharat_nova/core/constants/app_colors.dart';
import 'package:bharat_nova/core/constants/app_styles.dart';
import 'package:bharat_nova/features/feed/bloc/feed/feed_bloc.dart';
import 'package:bharat_nova/features/feed/bloc/feed/feed_event.dart';
import 'package:bharat_nova/features/feed/bloc/feed/feed_state.dart';
import '../widgets/post_card.dart';
import '../widgets/shimmer_feed_loader.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch initial posts on load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<FeedBloc>(context).add(const FetchInitialFeed());
    });

    // Set up infinite scrolling listener
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final feedBloc = BlocProvider.of<FeedBloc>(context);
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 300) {
      feedBloc.add(const FetchMoreFeed());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          // Custom category TabBar matching the Figma header
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFFE2E8F0),
                  width: 1.0,
                ),
              ),
            ),
            child: const TabBar(
              indicatorColor: AppColors.primary,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorWeight: 3.0,
              dividerColor: Colors.transparent,
              labelColor: AppColors.primary,
              labelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              unselectedLabelColor: Color(0xFF94A3B8),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              tabs: [
                Tab(text: 'Post'),
                Tab(text: 'Nova'),
                Tab(text: 'News'),
                Tab(text: 'Article'),
              ],
            ),
          ),
          
          // Tab views
          Expanded(
            child: TabBarView(
              children: [
                // "Post" Tab content - Paginated scrolling feed
                _buildPostFeed(),
                
                // Placeholder views for Nova, News, and Article
                _buildPlaceholderFeed('Nova Feed Coming Soon'),
                _buildPlaceholderFeed('News Feed Coming Soon'),
                _buildPlaceholderFeed('Article Feed Coming Soon'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostFeed() {
    return BlocBuilder<FeedBloc, FeedState>(
      builder: (context, state) {
        if (state.isLoading && state.posts.isEmpty) {
          return const SingleChildScrollView(
            child: ShimmerFeedLoader(),
          );
        }

        if (state.hasError && state.posts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 60,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Failed to load posts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    onPressed: () => BlocProvider.of<FeedBloc>(context).add(const FetchInitialFeed()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }

        if (state.posts.isEmpty) {
          return const Center(
            child: Text(
              'No posts available.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        return RefreshIndicator(
          color: AppColors.accentBlue,
          onRefresh: () async {
            BlocProvider.of<FeedBloc>(context).add(const RefreshFeed());
          },
          child: ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: state.posts.length + (state.hasMore ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < state.posts.length) {
                return PostCard(post: state.posts[index]);
              } else {
                // Bottom loading indicator for pagination
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0),
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentBlue),
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }

  Widget _buildPlaceholderFeed(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.feed_outlined,
            size: 48,
            color: AppColors.textLight,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
