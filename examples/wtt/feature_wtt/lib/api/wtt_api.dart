import 'dart:async';

import 'package:mobx/mobx.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../content/coach.dart';
import '../content/enums.dart';
import '../content/match.dart';
import '../content/player.dart';
import '../content/score.dart';
import '../content/tournament.dart';
import '../content/umpire.dart';

class WttApi {
  final ContentProvider _provider;

  WttApi(this._provider);

  Future<List<Tournament>?> getTournaments() async {
    const query = '''*[_type == "${Tournament.schemaName}"]
    ''';

    return _provider.fetchMultiple<Tournament>(
      query,
      fromJson: Tournament.fromJson,
    );
  }

  Future<Tournament?> getTournament(String id) async {
    final query = '''*[_type == "${Tournament.schemaName}" && _id == \$id][0]
    ''';

    return _provider.fetchSingle<Tournament>(
      query,
      queryParams: {'id': id},
      fromJson: Tournament.fromJson,
    );
  }

  Future<List<Match>?> getMatches(
      {String? tournamentId, String? playerId}) async {
    final query = '''*[
    _type == "${Match.schemaName}" 
    ${tournamentId == null ? '' : '&& references(\$tid)'} 
    ${playerId == null ? '' : '&& (player1->._id == \$pid || player2->._id == \$pid || team1->player1->._id == \$pid || team1->player2->._id == \$pid || team2->player1->._id == \$pid || team2->player2->._id == \$pid)'}
    ] {
      ...,
      tournament->{
        ...,
      },
      player1->{
        ...,
        "slug": slug.current,
      },
      player2->{
        ...,
        "slug": slug.current,
      },
      team1->{
        ...,
        player1->{
          ...,
          "slug": slug.current,
        },
        player2->{
          ...,
          "slug": slug.current,
        },
      },
      team2->{
        ...,
        player1->{
          ...,
          "slug": slug.current,
        },
        player2->{
          ...,
          "slug": slug.current,
        },
      },
      score{
        games[]{
          player1Score,
          player2Score
        },
        winner->{
          ...,
          "slug": slug.current,
          player1->{
            ...,
            "slug": slug.current,
          },
          player2->{
            ...,
            "slug": slug.current,
          },
        }
      },
      winner->{
        ...,
        "slug": slug.current,
        player1->{
          ...,
          "slug": slug.current,
        },
        player2->{
          ...,
          "slug": slug.current,
        },
      },
    }''';

    return _provider.fetchMultiple<Match>(
      query,
      queryParams: {
        if (tournamentId != null) 'tid': tournamentId,
        if (playerId != null) 'pid': playerId,
      },
      fromJson: Match.fromJson,
    );
  }

  Future<Match?> getMatch(String id) async {
    final query = '''*[_type == "${Match.schemaName}" && _id == "$id"][0] {
      ...,
      tournament->{
        ...,
      },
      player1->{
        ...,
        "slug": slug.current,
      },
      player2->{
        ...,
        "slug": slug.current,
      },
      team1->{
        ...,
        player1->{
          ...,
          "slug": slug.current,
        },
        player2->{
          ...,
          "slug": slug.current,
        },
      },
      team2->{
        ...,
        player1->{
          ...,
          "slug": slug.current,
        },
        player2->{
          ...,
          "slug": slug.current,
        },
      },
      score{
        games[]{
          player1Score,
          player2Score
        },
        winner->{
          ...,
          "slug": slug.current,
          player1->{
            ...,
            "slug": slug.current,
          },
          player2->{
            ...,
            "slug": slug.current,
          },
        }
      },
    }''';

    return _provider.fetchSingle<Match>(
      query,
      fromJson: Match.fromJson,
    );
  }

  Future<List<Player>?> getPlayers() async {
    const query = '''*[_type == "${Player.schemaName}"]{
      ...,
      "slug": slug.current
    }
    ''';

    return _provider.fetchMultiple<Player>(
      query,
      fromJson: Player.fromJson,
    );
  }

  Future<Player?> getPlayer(String id) async {
    final query = '''*[_type == "${Player.schemaName}" && _id == "$id"][0] {
      ...,
      "slug": slug.current,
    }''';

    return _provider.fetchSingle<Player>(
      query,
      fromJson: Player.fromJson,
    );
  }

  Future<List<Coach>?> getCoaches() async {
    return _provider.fetchMultiple<Coach>(
      '''
*[_type == "${Coach.schemaName}"]{
  ...,
  "slug": slug.current,
  activePlayers[]->{
    ...,
    "slug": slug.current
  },
} | order(name asc)''',
      fromJson: Coach.fromJson,
    );
  }

  Future<Coach?> getCoach(String id) async {
    return _provider.fetchSingle<Coach>(
      '''
*[_type == "${Coach.schemaName}" && _id == \$id][0]{
  ...,
  "slug": slug.current,
  activePlayers[]->{
    ...,
    "slug": slug.current
  },
}
''',
      queryParams: {
        'id': id,
      },
      fromJson: Coach.fromJson,
    );
  }

  Future<List<Player>?> getCoachPlayers(String coachId) async {
    return _provider.fetchMultiple<Player>(
      '''
*[_type == "${Player.schemaName}" && references($coachId)] | order(name asc)''',
      fromJson: Player.fromJson,
    );
  }

  Future<List<Umpire>?> getUmpires() async {
    return _provider.fetchMultiple<Umpire>(
      '''
*[_type == "${Umpire.schemaName}"]{
  ...,
  "slug": slug.current,
} | order(name asc)''',
      fromJson: Umpire.fromJson,
    );
  }

  Future<Umpire?> getUmpire(String id) async {
    return _provider.fetchSingle<Umpire>(
      '''
*[_type == "${Umpire.schemaName}" && _id == \$id][0]{
  ...,
  "slug": slug.current,
}''',
      queryParams: {
        'id': id,
      },
      fromJson: Umpire.fromJson,
    );
  }

  (ObservableStream<LiveMatch>, Future<void> Function()) getLiveMatch(
      String matchId) {
    final query = '''*[_type == "${Match.schemaName}" && _id == \$matchId][0] {
      _id,
      status,
      score{
        ...,
        winner->{
          ...,
          "slug": slug.current,
          player1->{
            ...,
            "slug": slug.current,
          },
          player2->{
            ...,
            "slug": slug.current,
          },
        }
      }
    }''';

    final controller = StreamController<LiveMatch>();
    Timer? timer;

    // Initial fetch
    fetchScore() async {
      final result = await _provider.fetchSingle(
        query,
        queryParams: {'matchId': matchId},
        fromJson: LiveMatch.fromJson,
      );

      if (result == null || result.score == null) {
        timer?.cancel();
        return;
      }

      // Only continue streaming if match is ongoing
      if (result.status != MatchStatus.ongoing) {
        timer?.cancel();
      }

      controller.add(result);
    }

    // Start the timer
    timer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => fetchScore(),
    );

    // Initial fetch
    fetchScore();

    // Convert the stream to an ObservableStream
    final stream = ObservableStream(
      controller.stream,
      initialValue: LiveMatch(
          id: matchId,
          status: MatchStatus.ongoing,
          score: Score(games: const [])),
    );

    return (
      stream,
      () async {
        timer?.cancel();
        await controller.close();
      }
    );
  }
}
