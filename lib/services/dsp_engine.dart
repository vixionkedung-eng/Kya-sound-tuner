import 'dart:async';
import '../models/pitch_data.dart';

class AudioDspEngine {
  final _controller = StreamController<PitchData>.broadcast();

  Stream<PitchData> get pitchStream => _controller.stream;

  Timer? _timer;
  double _phase = 0;

  void startSimulator() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      _phase += 0.2;

      final cents = 20.0 * (1 - (_phase % 2));
      final locked = cents.abs() < 5;

      _controller.add(
        PitchData(
          noteName: "A4",
          frequency: 440.0 + (cents / 10),
          cents: cents,
          isLocked: locked,
        ),
      );
    });
  }

  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
