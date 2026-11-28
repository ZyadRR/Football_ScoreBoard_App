import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';

class MatchModels extends MatchEntity {
  MatchModels({
    required super.homeTeamName,
    required super.awayTeamName,
    required super.id,
    required super.competitionName,
    required super.kickoff,
    required super.status,
    super.awayScore,
    super.awaycrest,
    super.homeScore,
    super.homecrest,
  });
  factory MatchModels.fromjson(Map<String, dynamic> json) {
    return MatchModels(
      homeTeamName: json['homeTeam']['name'],
      awayTeamName: json['awayTeam']['name'],
      id: json['id'],
      competitionName: json['competition']['name'],
      kickoff: json['startDate'],
      status: json['status'],
    );
  }
}
