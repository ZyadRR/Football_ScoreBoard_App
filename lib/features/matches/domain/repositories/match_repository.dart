import 'package:dartz/dartz.dart';
import 'package:flutter_clean_starter/core/error/failures.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';

abstract class MatchRepository {
  Future<Either<Failure, List<MatchEntity>>> getmatches(
    DateTime dateFrom,
    DateTime dateTo,
  );
}
