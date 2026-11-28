import 'package:equatable/equatable.dart';

class MatchEntity extends Equatable {
  final int id;
  final String competitionName;
  final String homeTeamName;
  final String awayTeamName;
  final int? homeScore;
  final int? awayScore;

  final String? homecrest;
  final String? awaycrest;
  final DateTime kickoff;
  final MatchStatus status;

  const MatchEntity({
    required this.id,
    required this.awayScore,
    required this.homeScore,
    required this.competitionName,
    this.awaycrest,
    required this.awayTeamName,
    required this.kickoff,
    this.homecrest,
    required this.homeTeamName,
    required this.status,
  });
  @override
  List<Object?> get props => [
    id,
    competitionName,
    homeScore,
    awayScore,
    kickoff,
    awaycrest,
    homecrest,
    homeTeamName,
    awayTeamName,
    status,
  ];
}

enum MatchStatus { scheduled, live, finished, postponed }
