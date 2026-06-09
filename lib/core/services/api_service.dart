import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import 'package:bharat_nova/features/feed/models/post_model.dart';
import 'package:bharat_nova/core/utils/mock_data.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com/posts';

  Future<List<PostModel>> fetchPosts({required int limit, required int skip}) async {
    try {
      final url = Uri.parse('$baseUrl?limit=$limit&skip=$skip');
      developer.log('Fetching posts from: $url');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> postsJson = data['posts'] ?? [];
        List<PostModel> posts = [];

        for (int i = 0; i < postsJson.length; i++) {
          final Map<String, dynamic> postMap = postsJson[i];
          final int postId = postMap['id'] as int;

          // Inject customized high-fidelity data matching the Figma screenshots for ID 1 and 2
          if (postId == 1) {
            posts.add(
              PostModel(
                id: 1,
                authorName: 'Revanth Reddy',
                authorHandle: '@Reva_reddy852',
                authorAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', // Revanth Reddy
                isVerified: true,
                location: 'Mumbai, India',
                timeAgo: '1d',
                bodyText:
                    'Hyderabad: Telangana Chief Minister, A. Revanth Reddy, on Thursday said that delimitation is going to be a limitation for the South...Read More\n\n'
                    'He also alleged that the Centre was conspiring against South Indian states in the name of delimitation. '
                    'He said the Congress party has in principle decided to attend the meeting of political parties called by Tamil Nadu Chief Minister and DMK leader MK Stalin in Chennai on March 22 to discuss the impact of the proposed delimitation on the Southern states.\n\n'
                    'Revanth Reddy, who is one of the seven chief ministers invited by CM Stalin for the meeting, said he would attend the meeting after taking permission from the Congress high comm...',
                imageUrls: [
                  'https://images.unsplash.com/photo-1540910419892-4a36d2c3266c?w=800', // News / Press conference
                  'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800',
                  'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800',
                ],
                likes: 228,
                comments: 18,
                reposts: 48,
                views: 48,
                bookmarks: 20,
                isRepostedByMe: true, // You Reposted header
              ),
            );
          } else if (postId == 2) {
            posts.add(
              PostModel(
                id: 2,
                authorName: 'Shivraj singh',
                authorHandle: '@SSC_shivraj',
                authorAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150', // Shivraj Singh
                isVerified: true,
                location: 'Bhopal, India',
                timeAgo: '10 Jan 2024',
                bodyText: "Having presided over the BJP's thumping victory in the Madhya Pradesh Assembly polls.",
                imageUrls: [
                  'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800', // BJP Victory / Assembly background
                  'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800',
                ],
                likes: 228,
                comments: 18,
                reposts: 48,
                views: 48,
                bookmarks: 20,
                isRepostedByMe: false,
                quotePost: QuotePostModel(
                  authorName: 'Revanth Reddy',
                  authorHandle: '@Reva_reddy852',
                  authorAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
                  isVerified: true,
                  timeAgo: '1d',
                  bodyText:
                      'He also alleged that the Centre was conspiring against South Indian states in the name of delimitation. '
                      'He said the Congress party has in prin...',
                  thumbnailUrl: 'https://images.unsplash.com/photo-1540910419892-4a36d2c3266c?w=150',
                  likes: 228,
                  comments: 18,
                  reposts: 48,
                  views: 48,
                  bookmarks: 20,
                ),
              ),
            );
          } else {
            // General posts dynamically loaded and mapped
            final authorInfo = MockData.getAuthorForIndex(postId);
            final imagesList = MockData.getImagesForIndex(postId);

            posts.add(
              PostModel.fromJson(
                postMap,
                authorName: authorInfo['name'],
                authorHandle: authorInfo['handle'],
                authorAvatar: authorInfo['avatar'],
                isVerified: authorInfo['isVerified'],
                location: authorInfo['location'],
                timeAgo: authorInfo['timeAgo'],
                imageUrls: imagesList,
                isRepostedByMe: authorInfo['isReposted'],
              ),
            );
          }
        }
        return posts;
      } else {
        throw Exception('Failed to load posts from server. Status code: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching posts: $e');
      rethrow;
    }
  }
}
