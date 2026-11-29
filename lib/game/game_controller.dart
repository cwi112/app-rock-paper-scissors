import 'dart:math';

import 'package:flutter/foundation.dart';

import 'hand.dart';

/// 게임 규칙과 점수. 화면과 분리해 두어 테스트하기 쉽다.
class GameController extends ChangeNotifier {
  GameController({Random? random}) : _random = random ?? Random();

  static const int bet = 1000;
  static const int chargeAmount = 10000;

  final Random _random;

  int points = 0;
  int wins = 0;
  int draws = 0;
  int losses = 0;
  RoundResult? lastResult;

  bool get canPlay => points >= bet;

  Hand randomHand() => Hand.values[_random.nextInt(Hand.values.length)];

  /// 한 판 진행. 포인트가 모자라면 null.
  RoundResult? play(Hand me, {Hand? com}) {
    if (!canPlay) return null;
    final result = RoundResult(me: me, com: com ?? randomHand());
    switch (result.outcome) {
      case Outcome.win:
        wins++;
        points += bet;
      case Outcome.lose:
        losses++;
        points -= bet;
      case Outcome.draw:
        draws++;
    }
    lastResult = result;
    notifyListeners();
    return result;
  }

  void charge() {
    points += chargeAmount;
    notifyListeners();
  }

  void reset() {
    points = wins = draws = losses = 0;
    lastResult = null;
    notifyListeners();
  }
}
