import 'package:dartz/dartz.dart';

import 'package:flutter_clean_starter/core/error/exceptions.dart';
import 'package:flutter_clean_starter/core/error/failures.dart';
import 'package:flutter_clean_starter/features/matches/data/datasrc/match_datasrc.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/domain/repositories/match_repository.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchDatasrc datasrc;
  MatchRepositoryImpl(this.datasrc);
  @override
  Future<Either<Failure, List<MatchEntity>>> getmatches(
    DateTime dateFrom,
    DateTime dateTo,
  ) async {
    try {
      final matches = await datasrc.getmatches(dateFrom, dateTo);
      return Right(matches);
    } on ServerException catch (e) {
      if (e.statusCode == null) {
        return const Left(NetworkFailure());
      }
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on TypeError {
      return const Left(
        ServerFailure('Unexpected data received from the server'),
      );
    }
  }
}
