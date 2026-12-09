import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key, this.onPlayNote});

  final void Function(int soundNumber)? onPlayNote;

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  AudioPlayer? _player;

  Future<void> _playSound(int soundNumber) async {
    if (widget.onPlayNote != null) {
      widget.onPlayNote!(soundNumber);
      return;
    }
    try {
      _player ??= AudioPlayer();
      await _player!.stop();
      await _player!.play(AssetSource('audio/note$soundNumber.wav'));
    } catch (_) {
      // Gracefully ignore audio platform errors in headless environments.
    }
  }

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  Widget _buildKey({
    required Color color,
    required int soundNumber,
    required String noteLabel,
  }) {
    return Expanded(
      child: TextButton(
        key: Key('xylophone_key_$soundNumber'),
        style: TextButton.styleFrom(
          backgroundColor: color,
          foregroundColor: soundNumber == 3 ? Colors.black87 : Colors.white,
          shape: const RoundedRectangleBorder(),
        ),
        onPressed: () => _playSound(soundNumber),
        child: Text(
          noteLabel,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xylophone',
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildKey(color: Colors.red, soundNumber: 1, noteLabel: 'C'),
              _buildKey(color: Colors.orange, soundNumber: 2, noteLabel: 'D'),
              _buildKey(color: Colors.yellow, soundNumber: 3, noteLabel: 'E'),
              _buildKey(color: Colors.green, soundNumber: 4, noteLabel: 'F'),
              _buildKey(color: Colors.teal, soundNumber: 5, noteLabel: 'G'),
              _buildKey(color: Colors.blue, soundNumber: 6, noteLabel: 'A'),
              _buildKey(color: Colors.purple, soundNumber: 7, noteLabel: 'B'),
            ],
          ),
        ),
      ),
    );
  }
}
