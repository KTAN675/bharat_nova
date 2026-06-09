
class MockData {
  // Avatars for different authors
  static const List<String> avatars = [
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150', // Woman
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', // Man 1
    'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=150', // Man 2
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150', // Woman 2
    'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150', // Man 3
  ];

  // News/Post images for carousels
  static const List<String> feedImages = [
    'https://images.unsplash.com/photo-1540910419892-4a36d2c3266c?w=800', // News conference / Assembly
    'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800', // Group meeting
    'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800', // Office meeting
    'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800', // Corporate building
    'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=800', // Workspace
  ];

  // Authors mapping
  static const List<Map<String, dynamic>> mockAuthors = [
    {'name': 'Rahul Sharma', 'handle': '@rahul_sharma', 'location': 'New Delhi, India'},
    {'name': 'Priya Patel', 'handle': '@priya_patel', 'location': 'Ahmedabad, India'},
    {'name': 'Amit Verma', 'handle': '@amit_verma', 'location': 'Lucknow, India'},
    {'name': 'Anjali Nair', 'handle': '@anjali_nair', 'location': 'Kochi, India'},
    {'name': 'Vikram Singh', 'handle': '@vikram_singh', 'location': 'Jaipur, India'},
    {'name': 'Sneha Rao', 'handle': '@sneha_rao', 'location': 'Bengaluru, India'},
  ];

  // Gets user profile info based on index
  static Map<String, dynamic> getAuthorForIndex(int index) {
    int authorIdx = index % mockAuthors.length;
    int avatarIdx = index % avatars.length;
    
    var author = mockAuthors[authorIdx];
    return {
      'name': author['name'],
      'handle': author['handle'],
      'avatar': avatars[avatarIdx],
      'location': author['location'],
      'isVerified': index % 2 == 0,
      'timeAgo': '${(index % 5) + 1}h',
      'isReposted': index % 3 == 0,
    };
  }

  // Generates a list of images for a carousel
  static List<String> getImagesForIndex(int index) {
    int imageCount = (index % 3) + 1; // 1 to 3 images
    List<String> images = [];
    for (int i = 0; i < imageCount; i++) {
      int imageIdx = (index + i) % feedImages.length;
      images.add(feedImages[imageIdx]);
    }
    return images;
  }
}
