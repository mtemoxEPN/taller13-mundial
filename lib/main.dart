import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'features/matches/data/datasources/match_remote_data_source.dart';
import 'features/matches/data/repositories/match_repository_impl.dart';
import 'features/matches/domain/usecases/get_matches_by_date_usecase.dart';
import 'features/matches/domain/usecases/get_match_detail_usecase.dart';
import 'features/matches/presentation/screens/home_screen.dart';

void main() {
  final dio = Dio();
  final remoteDataSource = MatchRemoteDataSourceImpl(dio);
  final repository = MatchRepositoryImpl(remoteDataSource);
  
  final getMatchesUseCase = GetMatchesByDateUseCase(repository);
  final getMatchDetailUseCase = GetMatchDetailUseCase(repository);

  runApp(MyApp(
    getMatchesUseCase: getMatchesUseCase,
    getMatchDetailUseCase: getMatchDetailUseCase,
  ));
}

class MyApp extends StatelessWidget {
  final GetMatchesByDateUseCase getMatchesUseCase;
  final GetMatchDetailUseCase getMatchDetailUseCase;

  const MyApp({
    super.key,
    required this.getMatchesUseCase,
    required this.getMatchDetailUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplicación Mundial 2026',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF01002C), // fifa-blue
          primary: const Color(0xFF01002C),
          secondary: const Color(0xFF006C4A), // Verde secundario
          surface: const Color(0xFFF8F9FA), // Fondo claro
          background: const Color(0xFFF8F9FA),
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        getMatchesUseCase: getMatchesUseCase,
        getMatchDetailUseCase: getMatchDetailUseCase,
      ),
    );
  }
}
