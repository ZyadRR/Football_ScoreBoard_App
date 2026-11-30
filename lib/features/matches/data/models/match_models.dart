import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';

class MatchModels extends MatchEntity {
 const MatchModels({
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
      homeTeamName: json['homeTeam']['shortName']??json['homeTeam']['name']??'TBD',
      awayTeamName: json['awayTeam']['shortName']??json['awayTeam']['name']??'TBD',
      id: json['id'],
      competitionName: json['competition']['name'],
      kickoff: DateTime.parse(json['utcDate']),
      status: parsestatus(json['status']) ,
      homeScore: json['score']['fullTime']['home'],
      awayScore: json['score']['fullTime']['away'],
      homecrest: json['homeTeam']['crest'],
      awaycrest: json['awayTeam']['crest']
    );
  }
}
  MatchStatus parsestatus(String? status){
    
   switch(status){
    case 'Timed' || 'SCHEDULED':
    return MatchStatus.scheduled;
    case 'IN_PLAY'|| 'PAUSED'|| 'EXTRA_TIME'|| 'PENALTY_SHOOTOUT':
    return MatchStatus.live;
    case 'FINISHED' || 'AWARDED':
    return MatchStatus.finished;
    case 'POSTPONED'|| 'SUSPENDED' || 'CANCELLED':
    return MatchStatus.postponed;
    default:
    return  MatchStatus.scheduled;
   }
}
