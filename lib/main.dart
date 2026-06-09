import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/app_colors.dart';
import 'features/feed/bloc/location/location_bloc.dart';
import 'features/feed/bloc/feed/feed_bloc.dart';
import 'features/feed/presentation/screens/home_screen.dart';

void main() {
  // Ensure Flutter framework binding is initialized before service startup
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocationBloc>(
          create: (_) => LocationBloc(),
        ),
        BlocProvider<FeedBloc>(
          create: (_) => FeedBloc(),
        ),
      ],
      child: MaterialApp(
        title: 'BharatNova',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            secondary: AppColors.accentBlue,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
