import 'package:equatable/equatable.dart';

abstract class MatchEvent extends Equatable {
  @override
  List<Object?> get props => [];
  const MatchEvent();
}

class LoadMatch extends MatchEvent{
  
  const LoadMatch();
}

