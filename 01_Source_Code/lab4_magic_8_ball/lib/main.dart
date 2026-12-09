import 'dart:math';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Magic8BallApp());
}

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magic 8 Ball',
      home: BallPage(),
    );
  }
}

class BallPage extends StatelessWidget {
  const BallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: const Text('Ask Me Anything'),
        centerTitle: true,
      ),
      body: const Ball(),
    );
  }
}

class Ball extends StatefulWidget {
  const Ball({super.key, this.random});

  final Random? random;

  @override
  State<Ball> createState() => _BallState();
}

class _BallState extends State<Ball> {
  late final Random _rng = widget.random ?? Random();
  int ballNumber = 1;
  int askCount = 0;

  void _shakeBall() {
    setState(() {
      ballNumber = _rng.nextInt(5) + 1;
      askCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Expanded(
              child: TextButton(
                key: const Key('magic_ball_btn'),
                onPressed: _shakeBall,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: Image.asset(
                    'assets/images/ball$ballNumber.png',
                    key: ValueKey<int>(ballNumber),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            Text(
              askCount == 0
                  ? 'Tap the Magic 8 Ball to ask a question'
                  : 'Tap again to ask another question (Asked: $askCount)',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
