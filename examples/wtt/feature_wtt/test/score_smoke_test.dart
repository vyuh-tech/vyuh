import 'package:feature_wtt/content/score.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a Studio score preserves deuce and counts only completed games', () {
    final score = Score.fromJson({
      '_type': 'wtt.score',
      'games': [
        {'player1Score': 11, 'player2Score': 9},
        {'player1Score': 11, 'player2Score': 12, 'servingPlayer': 'player2'},
        {'player1Score': 12, 'player2Score': 14},
      ],
    });

    expect(score.games[1].servingPlayer, ServingPlayer.player2);
    expect(score.games[1].isOver, isFalse);
    expect(score.games[2].player2Wins, isTrue);
    expect(score.display, '1 - 1');
    expect(score.winner, isNull);
  });
}
