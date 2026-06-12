class Match {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;
  final DateTime date;
  final String? stadium;
  final String? group;
  final String phase;

  Match({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    required this.date,
    this.stadium,
    this.group,
    required this.phase,
  });

  bool get hasStarted => homeScore != null && awayScore != null;
  String get scoreOrVs => hasStarted ? '$homeScore - $awayScore' : 'vs';
}
