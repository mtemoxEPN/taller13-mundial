import '../../domain/entities/match.dart';
import '../../domain/repositories/match_repository.dart';
import '../datasources/match_remote_data_source.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDataSource remoteDataSource;

  MatchRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Match>> getMatchesByDate(DateTime date) async {
    return await remoteDataSource.getMatchesByDate(date);
  }

  @override
  Future<Match> getMatchDetail(String id) async {
    return await remoteDataSource.getMatchDetail(id);
  }
}
