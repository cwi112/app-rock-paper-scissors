/// 가위·바위·보. 순서가 승패 계산에 쓰이므로 바꾸지 않는다.
enum Hand {
  scissors('가위', 'assets/images/scissors.png'),
  rock('바위', 'assets/images/rock.png'),
  paper('보', 'assets/images/paper.png');

  const Hand(this.label, this.asset);

  final String label;
  final String asset;

  /// 바위 > 가위, 보 > 바위, 가위 > 보
  bool beats(Hand other) => (index - other.index) % 3 == 1;
}

enum Outcome { win, draw, lose }

class RoundResult {
  const RoundResult({required this.me, required this.com});

  final Hand me;
  final Hand com;

  Outcome get outcome {
    if (me == com) return Outcome.draw;
    return me.beats(com) ? Outcome.win : Outcome.lose;
  }
}
