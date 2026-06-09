import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:bharat_nova/core/constants/app_colors.dart';
import 'package:bharat_nova/features/feed/bloc/location/location_bloc.dart';
import 'package:bharat_nova/features/feed/bloc/location/location_event.dart';
import 'feed_screen.dart';
import 'package:fluttertoast/fluttertoast.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Drawer / Menu trigger helper
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Main navigation screens
  final List<Widget> _screens = [
    const FeedScreen(),
    const _PlaceholderScreen(title: 'Search Page'),
    const _PlaceholderScreen(title: 'Book/Article Shelf'),
    const _PlaceholderScreen(title: 'Create Post'), // FAB trigger placeholder
    const _PlaceholderScreen(title: 'Video Feeds'),
    const _PlaceholderScreen(title: 'Notifications'),
    const _PlaceholderScreen(title: 'Profile Settings'),
  ];

  @override
  void initState() {
    super.initState();
    // Initialize permissions and city location queries on app launch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<LocationBloc>(context).add(const RequestLocationPermissionAndFetchCity());
    });
  }

  @override
  Widget build(BuildContext context) {
    final locationState = context.watch<LocationBloc>().state;
    final screenWidth = MediaQuery.of(context).size.width;
    // Calculate the maximum width available for the location text to prevent it from overlapping the centered brand logo
    final maxLocationWidth = (screenWidth - 170) / 2 - 24;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      
      // Left Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: AppColors.primary),
              child: Text(
                'BharatNova Menu',
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _selectedIndex = 0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56.0),
        child: Container(
          color: Colors.white,
          child: SafeArea(
            child: Container(
              height: 56.0,
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // 1. Hamburger menu on the left
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 22,
                            height: 2.2,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 4.5),
                          Container(
                            width: 22,
                            height: 2.2,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 4.5),
                          Container(
                            width: 14,
                            height: 2.2,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                      onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                    ),
                  ),

                  // 2. Brand Title centered exactly in the middle of the screen
                  Align(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'BHARATN',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 20,
                            fontFamily: 'Georgia',
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(width: 1.5),
                        Image.asset(
                          'assets/images/app_icon_ashoka.png',
                          height: 21,
                          width: 21,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 1.5),
                        const Text(
                          'VA',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 20,
                            fontFamily: 'Georgia',
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3. Location on the right
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => BlocProvider.of<LocationBloc>(context).add(const RefreshLocationCity()),
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: AppColors.primary,
                            size: 19,
                          ),
                          const SizedBox(width: 2),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: maxLocationWidth > 40 ? maxLocationWidth : 80,
                            ),
                            child: Text(
                              locationState.currentCity.replaceAll(' ', '\n'),
                              style: const TextStyle(
                                color: Color(0xFF334155),
                                fontWeight: FontWeight.w500,
                                fontSize: 12.0,
                                height: 1.1,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      
      // Main Body
      body: _screens[_selectedIndex],

      // Custom overlapping floating action button bottom structure
      bottomNavigationBar: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // White Bottom Bar
          Container(
            height: 77,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(index: 0, activeIcon: Icons.home, inactiveIcon: Icons.home_outlined),
                    _buildNavItem(index: 1, activeIcon: Icons.search, inactiveIcon: Icons.search),
                    _buildNavItem(index: 2, activeIcon: Icons.article, inactiveIcon: Icons.article_outlined),
                    const SizedBox(width: 54), // Spacer for the FAB in the middle
                    _buildNavItem(index: 4, activeIcon: Icons.play_circle_filled, inactiveIcon: Icons.play_circle_outline),
                    _buildNavItem(index: 5, activeIcon: Icons.notifications, inactiveIcon: Icons.notifications_none),
                    _buildProfileItem(index: 6),
                  ],
                ),
              ),
            ),
          ),
          
          // Overlapping FAB center button (floating on top of the bar)
          Positioned(
            top: -1, // Elevates the button so it sits on the top edge
            child: GestureDetector(
              onTap: () {
                setState(() => _selectedIndex = 3);
                Fluttertoast.showToast(
                  msg: 'Nova Creation page clicked!',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: AppColors.primary,
                  textColor: Colors.white,
                );
              },
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Opacity(
                        opacity: 0.35,
                        child: Image.asset(
                          'assets/images/app_icon_ashoka.png',
                          width: 48,
                          height: 48,
                          fit: BoxFit.contain,
                          color: Colors.white,
                          colorBlendMode: BlendMode.srcIn,
                        ),
                      ),
                      const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData activeIcon,
    required IconData inactiveIcon,
  }) {
    final bool isActive = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (index == 2)
            Text(
              'BN',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: isActive ? AppColors.primary : AppColors.textLight,
                letterSpacing: -1.2,
                fontFamily: 'Georgia',
              ),
            )
          else
            Icon(
              isActive ? activeIcon : inactiveIcon,
              color: isActive ? AppColors.primary : AppColors.textLight,
              size: 26,
            ),
        ],
      ),
    );
  }

  Widget _buildProfileItem({required int index}) {
    final bool isActive = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(1.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? AppColors.primary : const Color(0xFFE2E8F0),
                width: 1.5,
              ),
            ),
            child: const CircleAvatar(
              radius: 12.0,
              backgroundImage: CachedNetworkImageProvider(
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100', // Matches profile pic
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  
  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
