import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_starter/core/error/failures.dart';
import 'package:flutter_clean_starter/features/matches/domain/usecases/matches_usecases.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_event.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  final MatchesUsecases getusecase;
    MatchBloc({required this.getusecase}):super(const Matchinitial()){
          on<LoadMatch>(loadMatches);
      
    }
   
  String messageFor(Failure failure) {
    if (failure is NetworkFailure) return 'Check your internet connection.';
    if (failure is ServerFailure && failure.statusCode == 429) {
      return 'Too many requests. Please wait a minute and try again.';
    }
    return 'Something went wrong. Please try again.';
  }

   Future<void>loadMatches(LoadMatch event , Emitter<MatchState>emit) async{
          
    emit(const MatchLoading());
    final DateTime today= DateTime.now();
    final result = await getusecase(MatchParams(dateFrom: today.subtract(Duration(days: 3)) ,dateTo: today.add(Duration(days: 3)) ));
   
      result.fold(
      (failure) => emit(MatchError(messageFor( failure))),
      (matches) => emit(matches.isEmpty ? const Matchempty() : MatchLoaded(matches)),
    );

   
}
}