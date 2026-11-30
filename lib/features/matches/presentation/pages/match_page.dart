import 'package:flutter/widgets.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/presentation/widgets/cards.dart';
import 'package:material_ui/material_ui.dart';

class Match_Page extends StatelessWidget {
  const Match_Page({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title:Text('Football Live Score') ,
          centerTitle: true,
          bottom: TabBar(tabs: [
            Tab(
              child: Text('Matches', style: TextStyle(color: Colors.white)) ,
            ),
            Tab(
               child:  Text('Linups', style: TextStyle(color: Colors.white)),
            ),
              Tab(
               child:  Text('Stats', style: TextStyle(color: Colors.white)),
            ),
              Tab(
               child:  Text('Table', style: TextStyle(color: Colors.white)),
            )
          ]),
        ),
        body: TabBarView(
          children:[ ListView(
            padding: const EdgeInsets.all(16),
            children: [
              MatchCard(
                match: MatchEntity(
                  id: 5,
                  awayScore: 3,
                  homeScore: 2,
                  competitionName: 'nigga',
                  awayTeamName: 'EGY',
                  kickoff: DateTime.now(),
                  homeTeamName: 'SEN',
                  status: MatchStatus.finished,
                ),
              ),
               MatchCard(
                match: MatchEntity(
                  id: 5,
                  awayScore: null,
                  homeScore: null,
                  competitionName: 'nigga',
                  awayTeamName: 'manu',
                  kickoff: DateTime.now(),
                  homeTeamName: 'liv',
                  status: MatchStatus.live,
                ),
              ),
               MatchCard(
                match: MatchEntity(
                  id: 5,
                  awayScore: 3,
                  homeScore: 2,
                  competitionName: 'nigga',
                  awayTeamName: 'POR',
                  kickoff: DateTime.now(),
                  homeTeamName: 'GER',
                  status: MatchStatus.postponed,
                ),
              ),
               MatchCard(
                match: MatchEntity(
                  id: 5,
                  awayScore: 1,
                  homeScore: 1,
                  competitionName: 'nigga',
                  awayTeamName: 'ZSC',
                  kickoff: DateTime.now(),
                  homeTeamName: 'ASC',
                  status: MatchStatus.scheduled,
                ),
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
