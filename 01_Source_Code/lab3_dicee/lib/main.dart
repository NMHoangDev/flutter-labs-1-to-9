import 'dart:math';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DiceeApp());
}

class DiceeApp extends StatelessWidget {
  const DiceeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dicee',
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: const Text('Dicee'),
          centerTitle: true,
          backgroundColor: Colors.red.shade700,
          foregroundColor: Colors.white,
        ),
        body: const DicePage(),
      ),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key, this.random});

  final Random? random;

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  late final Random _rng = widget.random ?? Random();
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;
  int rollCount = 0;

  void _changeDiceFace() {
    setState(() {
      leftDiceNumber = _rng.nextInt(6) + 1;
      rightDiceNumber = _rng.nextInt(6) + 1;
      rollCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: TextButton(
                  key: const Key('left_dice_btn'),
                  onPressed: _changeDiceFace,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset('assets/images/dice$leftDiceNumber.png'),
                  ),
                ),
              ),
              Expanded(
                child: TextButton(
                  key: const Key('right_dice_btn'),
                  onPressed: _changeDiceFace,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset('assets/images/dice$rightDiceNumber.png'),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24.0),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: Colors.red.shade900.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Text(
              'Total: ${leftDiceNumber + rightDiceNumber} • Rolls: $rollCount',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
