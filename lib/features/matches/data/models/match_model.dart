import '../../domain/entities/match.dart';

class MatchModel extends Match {
  MatchModel({
    required super.id,
    required super.homeTeam,
    required super.awayTeam,
    super.homeScore,
    super.awayScore,
    required super.date,
    super.stadium,
    super.group,
    required super.phase,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'].toString(),
      homeTeam: json['homeTeam']?['name'] ?? 'Por Definir',
      awayTeam: json['awayTeam']?['name'] ?? 'Por Definir',
      homeScore: json['score']?['fullTime']?['home'] ?? 0,
      awayScore: json['score']?['fullTime']?['away'] ?? 0,
      date: DateTime.parse(json['utcDate'] ?? DateTime.now().toIso8601String()),
      stadium: json['venue'] ?? 'Sede por Definir',
      group: json['group'] ?? 'Fase de Grupos',
      phase: json['stage'] ?? 'Mundial',
    );
  }
}
