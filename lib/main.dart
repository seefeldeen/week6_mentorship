import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/apptheme/appthemes.dart';
import 'core/apptheme/themecubit.dart';
import 'core/network/api_service.dart';
import 'core/storage/movie_cach.dart';
import 'features/movies/data/repo/movie_repo.dart';
import 'features/movies/presentation/bloc/movie_bloc.dart';
import 'features/movies/presentation/screens/movie_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheManager.init();

  final dioClient = DioClient();
  final movieRepo = MovieRepository(dioClient);

  runApp(MyApp(movieRepo: movieRepo));
}

class MyApp extends StatelessWidget {
  final MovieRepository movieRepo;
  const MyApp({super.key, required this.movieRepo});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MovieBloc(movieRepo)),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Movie Explorer',
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeMode,
            home: const MoviesListScreen(),
          );
        },
      ),
    );
  }
}
