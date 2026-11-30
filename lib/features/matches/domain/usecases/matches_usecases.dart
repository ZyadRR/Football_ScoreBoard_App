import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_clean_starter/core/error/failures.dart';
import 'package:flutter_clean_starter/core/usecases/usecase.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/domain/repositories/match_repository.dart';

class MatchesUsecases extends UseCase<List<MatchEntity>, MatchParams> {
  final MatchRepository repository;
  MatchesUsecases(this.repository);
  @override
  Future<Either<Failure, List<MatchEntity>>> call(MatchParams param) {
    return repository.getmatches(param.dateFrom, param.dateTo);
  }
}

class MatchParams extends Equatable {
  final DateTime dateTo;
  final DateTime dateFrom;
  const MatchParams({required this.dateFrom, required this.dateTo});
  @override
  List<Object?> get props => [dateFrom, dateTo];
}
