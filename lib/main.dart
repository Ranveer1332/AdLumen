import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/history/data/repositories/case_history_repository_impl.dart';
import 'features/history/domain/repositories/case_history_repository.dart';
import 'features/history/presentation/bloc/history_bloc.dart';
import 'features/history/presentation/bloc/history_event.dart';
import 'screens/splash_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const AdLumenApp());
}

class AdLumenApp extends StatelessWidget {
  final ICaseHistoryRepository? historyRepository;
  final Widget? home;

  const AdLumenApp({super.key, this.historyRepository, this.home});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryBloc(
        repository: historyRepository ?? CaseHistoryRepositoryImpl(),
      )..add(const LoadHistoryEvent()),
      child: MaterialApp(
        title: 'AdLumen',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.surface,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            surface: AppColors.surface,
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            error: AppColors.error,
          ),
          useMaterial3: true,
        ),
        home: home ?? const SplashScreen(),
      ),
    );
  }
}
