import 'package:equatable/equatable.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';

class MatchState extends Equatable {
@override
  List<Object?> get props => [];
  const MatchState();
}

class MatchLoading extends MatchState{
  const MatchLoading();
}
class Matchinitial extends MatchState{
  const Matchinitial();
}
class Matchempty extends MatchState{
  const Matchempty();
}
class MatchError extends MatchState{
  const MatchError(this.msg);
  final String msg;
   @override
  List<Object?> get props => [msg];
}
class MatchLoaded extends MatchState{
  final List<MatchEntity>matches;
  const MatchLoaded(this.matches);
  @override
  List<Object?> get props => [matches];
}