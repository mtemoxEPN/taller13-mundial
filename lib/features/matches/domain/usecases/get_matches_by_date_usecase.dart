import '../entities/match.dart';
import '../repositories/match_repository.dart';

class GetMatchesByDateUseCase {
  final MatchRepository repository;

  GetMatchesByDateUseCase(this.repository);

  Future<List<Match>> call(DateTime date) {
    return repository.getMatchesByDate(date);
  }
}
