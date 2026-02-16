import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vinance/core/utils/my_color.dart';
import 'package:vinance/core/utils/style.dart';

class CountDownTimer extends StatefulWidget {
  final VoidCallback onTimeComplete;
  final int duration;
  final TextStyle? textStyle;

  const CountDownTimer({super.key, required this.onTimeComplete, this.duration = 12, this.textStyle});

  @override
  State<CountDownTimer> createState() => _CountDownTimerState();
}

class _CountDownTimerState extends State<CountDownTimer> {
  Timer? _timer;
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    _counter = widget.duration;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_counter == 0) {
        _timer?.cancel(); // Stop the timer when countdown ends
        widget.onTimeComplete();
      } else {
        setState(() {
          _counter--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Ensure the timer is cancelled when the widget is disposed
    super.dispose();
  }

  String _formatDuration(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString();
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _formatDuration(_counter),
      style: widget.textStyle ?? boldDefault.copyWith(color: MyColor.getPrimaryColor()),
    );
  }
}
