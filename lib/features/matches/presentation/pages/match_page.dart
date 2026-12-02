import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_starter/core/di/injection_container.dart';
import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_bloc.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_event.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_state.dart';
import 'package:flutter_clean_starter/features/matches/presentation/widgets/cards.dart';
import 'package:material_ui/material_ui.dart';

class Match_Page extends StatelessWidget {
  const Match_Page({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<MatchBloc>()..add(LoadMatch()),
      
       
        child: Scaffold(
          appBar: AppBar(title: Text('Football Live Score') ,),
          
          body: MatchesView(),
        ),
      );
    
  }
}

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchBloc, MatchState>(
      builder: (context, state) {
        if (state is MatchLoaded) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<MatchBloc>().add(LoadMatch());
            },
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: state.matches.length,
              itemBuilder: (_, i) => MatchCard(match: state.matches[i]),
            ),
          );
        }
        if(state is Matchempty){
          return Empty(msg: 'No data yet!');
        }
        if(state is MatchError){
          return Error(msg: 'Error', retry:()=> context.read<MatchBloc>().add(LoadMatch()));
        }
        return Skeleton();
      },
    );
  }
}
class Skeleton extends StatelessWidget {
  const Skeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final color=Theme.of(context).colorScheme.surfaceContainerHighest;
    return ListView.builder(
      itemCount: 4,
      itemBuilder:(_,_)=>Card(
        child: Container(
          height: 120,
          color:color ,
        ),
      ) ,
      padding: EdgeInsets.all(16),
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}
class Empty extends StatelessWidget {
final String msg;
  const Empty({super.key , required this.msg});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
      mainAxisSize:   MainAxisSize.min,
        children: [
          
          Icon(Icons.sports_soccer ,size: 48,),
          SizedBox(height: 16,),
          Text(msg)
        ],
      ),
    );
  }
}
class Error extends StatelessWidget {
  const Error({super.key , required this.msg, required this.retry});
  final VoidCallback retry;
  final String msg;

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
             Text(msg,textAlign: TextAlign.center,),
             SizedBox(height: 16,),
             FilledButton(onPressed: retry, child: Text('Retry'))
        ],
      ),
    );
  }
}
