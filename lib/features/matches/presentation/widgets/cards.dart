import 'package:flutter_clean_starter/features/matches/domain/entities/match_entity.dart';
import 'package:flutter_clean_starter/features/matches/presentation/widgets/logo.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({super.key, required this.match});
  final MatchEntity match;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final home = match.homeScore?.toString() ?? '0';
    final away = match.awayScore?.toString() ?? '0';
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    match.competitionName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                 Text(
                        '${DateFormat('EEE, d MMM').format(match.kickoff.toLocal())}' ,  style: theme.textTheme.labelMedium?.copyWith(
          color: colors.onSurfaceVariant,))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Logo(url1: match.homecrest),
                      SizedBox(height: 10),
                      Text(
                        '${match.homeTeamName}',
                        style: theme.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$home - $away',
                            style: theme.textTheme.headlineMedium,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Text(
                        '${DateFormat('hh:mm a').format(match.kickoff.toLocal())}',
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Column(
                    children: [
                      Logo(url1: match.awaycrest),
                      SizedBox(height: 10),
                      Text(
                        '${match.awayTeamName}',
                        style: theme.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: colors.surfaceContainerHighest,
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              _statusText(match.status),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineSmall,
            ),
          ),
        ],
      ),
    );
  }

  String _statusText(MatchStatus status) {
    switch (status) {
      case MatchStatus.live:
        return 'Status: Live';
      case MatchStatus.finished:
        return 'Status: Match Finish';
      case MatchStatus.postponed:
        return 'Status: Postponed';
      case MatchStatus.scheduled:
        return 'Status: Still to Play';
    }
  }
}
