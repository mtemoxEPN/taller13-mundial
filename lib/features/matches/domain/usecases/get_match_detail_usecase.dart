import '../entities/match.dart';
import '../repositories/match_repository.dart';

class GetMatchDetailUseCase {
  final MatchRepository repository;

  GetMatchDetailUseCase(this.repository);

  Future<Match> call(String id) {
    return repository.getMatchDetail(id);
  }
}
