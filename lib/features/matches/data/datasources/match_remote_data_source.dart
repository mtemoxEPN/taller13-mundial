import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import '../models/match_model.dart';

abstract class MatchRemoteDataSource {
  Future<List<MatchModel>> getMatchesByDate(DateTime date);
  Future<MatchModel> getMatchDetail(String id);
}

class MatchRemoteDataSourceImpl implements MatchRemoteDataSource {
  final Dio dio;
  final String _apiKey = '5d463684e268402b92c05d7dd8895043';
  final String _baseUrl = 'https://api.football-data.org/v4';

  MatchRemoteDataSourceImpl(this.dio) {
    dio.options.baseUrl = _baseUrl;
    dio.options.headers = {
      'X-Auth-Token': _apiKey,
      'Accept': 'application/json',
    };
  }

  @override
  Future<List<MatchModel>> getMatchesByDate(DateTime date) async {
    try {
      final dateFromStr = DateFormat('yyyy-MM-dd').format(date.subtract(const Duration(days: 1)));
      final dateToStr = DateFormat('yyyy-MM-dd').format(date.add(const Duration(days: 1)));
      
      final response = await dio.get('/competitions/2000/matches', queryParameters: {
        'dateFrom': dateFromStr,
        'dateTo': dateToStr,
      });

      final List<dynamic> data = response.data['matches'] ?? [];
      final allMatches = data.map((json) {
        final match = MatchModel.fromJson(json);
        
        // --- INICIO DE QUEMADO MANUAL (HARDCODE) PARA PRESENTACIÓN ---
        final home = match.homeTeam.toLowerCase();
        final away = match.awayTeam.toLowerCase();
        
        // Corea del Sur vs Chequia -> Ayer (11 de Junio)
        if (home.contains('korea') || away.contains('korea') || home.contains('corea')) {
          return MatchModel(
            id: match.id, homeTeam: match.homeTeam, awayTeam: match.awayTeam,
            homeScore: match.homeScore, awayScore: match.awayScore,
            date: DateTime(2026, 6, 11, 14, 30),
            stadium: match.stadium, group: match.group, phase: match.phase
          );
        }
        // Estados Unidos vs Paraguay -> Hoy (12 de Junio)
        if (home.contains('usa') || home.contains('united states') || away.contains('paraguay')) {
          return MatchModel(
            id: match.id, homeTeam: match.homeTeam, awayTeam: match.awayTeam,
            homeScore: match.homeScore, awayScore: match.awayScore,
            date: DateTime(2026, 6, 12, 20, 0),
            stadium: match.stadium, group: match.group, phase: match.phase
          );
        }
        // Canadá vs Bosnia -> Hoy (12 de Junio)
        if (home.contains('canada') || away.contains('bosnia')) {
          return MatchModel(
            id: match.id, homeTeam: match.homeTeam, awayTeam: match.awayTeam,
            homeScore: match.homeScore, awayScore: match.awayScore,
            date: DateTime(2026, 6, 12, 15, 0),
            stadium: match.stadium, group: match.group, phase: match.phase
          );
        }
        // --- FIN DE QUEMADO MANUAL ---
        
        return match;
      }).toList();
      
      return allMatches.where((match) {
        final localDate = match.date.toLocal(); // Aquí toLocal ya no afecta a los quemados
        return localDate.year == date.year && 
               localDate.month == date.month && 
               localDate.day == date.day;
      }).toList();
    } catch (e) {
      throw Exception('Error de red al cargar partidos: $e');
    }
  }

  @override
  Future<MatchModel> getMatchDetail(String id) async {
    try {
      final response = await dio.get('/matches/$id');
      return MatchModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Error al cargar detalle: $e');
    }
  }
}
