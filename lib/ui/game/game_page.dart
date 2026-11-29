import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../game/game_controller.dart';
import '../../game/hand.dart';
import 'widgets/battle_view.dart';
import 'widgets/choice_bar.dart';
import 'widgets/point_card.dart';
import 'widgets/score_board.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key, this.controller});

  /// 테스트에서 결과를 고정하려고 넣는다. 없으면 새로 만든다.
  final GameController? controller;

  static const Duration rollDuration = Duration(milliseconds: 700);
  static const Duration rollTick = Duration(milliseconds: 90);

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late final GameController _game = widget.controller ?? GameController();

  Timer? _rollTimer;
  Hand? _picked;
  Hand? _rollingCom;

  bool get _rolling => _rollTimer != null;

  @override
  void dispose() {
    _rollTimer?.cancel();
    if (widget.controller == null) _game.dispose();
    super.dispose();
  }

  void _onPick(Hand hand) {
    if (!_game.canPlay) {
      _showNeedPoints();
      return;
    }
    HapticFeedback.selectionClick();
    final ticks = GamePage.rollDuration.inMilliseconds ~/ GamePage.rollTick.inMilliseconds;
    setState(() {
      _picked = hand;
      _rollingCom = _game.randomHand();
      // 컴퓨터 손을 잠깐 섞어 보여 준 뒤 결과를 낸다.
      _rollTimer = Timer.periodic(GamePage.rollTick, (timer) {
        if (timer.tick < ticks) {
          setState(() => _rollingCom = Hand.values[(_rollingCom!.index + 1) % 3]);
          return;
        }
        timer.cancel();
        setState(() => _rollTimer = null);
        final result = _game.play(hand);
        if (result?.outcome == Outcome.win) HapticFeedback.mediumImpact();
      });
    });
  }

  void _charge() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _game.charge();
  }

  void _showNeedPoints() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('포인트가 부족해요. 충전하고 시작하세요.'),
          action: SnackBarAction(label: '충전', onPressed: _charge),
        ),
      );
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('처음부터 다시 할까요?'),
        content: const Text('포인트와 전적이 모두 0으로 돌아가요.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('취소')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('초기화')),
        ],
      ),
    );
    if (ok != true) return;
    _rollTimer?.cancel();
    setState(() {
      _rollTimer = null;
      _picked = null;
    });
    _game.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('가위바위보'),
        actions: [
          IconButton(
            tooltip: '처음부터',
            onPressed: _confirmReset,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
          PopupMenuButton<void>(
            itemBuilder: (context) => [
              PopupMenuItem(
                onTap: () => showLicensePage(context: context, applicationName: '가위바위보'),
                child: const Text('오픈소스 라이선스'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _game,
          builder: (context, _) {
            final last = _game.lastResult;
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                children: [
                  PointCard(points: _game.points, onCharge: _charge),
                  const SizedBox(height: 12),
                  ScoreBoard(wins: _game.wins, draws: _game.draws, losses: _game.losses),
                  Expanded(
                    child: BattleView(
                      me: _rolling ? _picked : last?.me,
                      com: _rolling ? _rollingCom : last?.com,
                      outcome: _rolling ? null : last?.outcome,
                      rolling: _rolling,
                    ),
                  ),
                  ChoiceBar(onPick: _onPick, enabled: !_rolling),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
