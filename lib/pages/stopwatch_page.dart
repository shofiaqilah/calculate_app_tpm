import 'dart:async';
import 'package:flutter/material.dart';

class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  State<StopwatchPage> createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  String formatTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int remainingSeconds = seconds % 60;

    String hourStr = hours.toString().padLeft(2, '0');
    String minStr = minutes.toString().padLeft(2, '0');
    String secStr = remainingSeconds.toString().padLeft(2, '0');

    return "$hourStr:$minStr:$secStr";
  }

  int seconds = 0;
  Timer? timer;
  bool isRunning = false;

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        seconds++;
      });
    });

    setState(() {
      isRunning = true;
    });
  }

  void stopTimer() {
    timer?.cancel();
    setState(() {
      isRunning = false;
    });
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      seconds = 0;
      isRunning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stopwatch"),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              formatTime(seconds),
              style: TextStyle(
                fontSize: 50,
                fontFamily: 'RobotoMono',
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 30),

            // button start
            ElevatedButton(
              onPressed: isRunning ? null : startTimer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[500],
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.grey[400],
                disabledForegroundColor: Colors.white,
                minimumSize: Size(100, 55),
              ),
              child: Text(
                "Start",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: isRunning ? stopTimer : null,
              style: ElevatedButton.styleFrom( 
                backgroundColor: Colors.brown[500], 
                foregroundColor: Colors.white, 
                disabledBackgroundColor: Colors.grey[400], 
                disabledForegroundColor: Colors.white, 
                minimumSize: Size(100, 55),
                ), child: Text(
                  "Stop",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                ),
            ),
            SizedBox(height: 15),
            ElevatedButton(onPressed: resetTimer, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[600],
              foregroundColor: Colors.white,
              minimumSize: Size(100, 55),
            ),
            child: Text(
              "Reset",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),)),
          ],
        ),
      ),
    );
  }
}
