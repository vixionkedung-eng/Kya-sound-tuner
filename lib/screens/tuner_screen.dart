import 'package:flutter/material.dart';
import '../models/pitch_data.dart';
import '../services/dsp_engine.dart';
import '../widgets/tuner_meter.dart';

class TunerHomeScreen extends StatefulWidget {
  const TunerHomeScreen({super.key});

  @override
  State<TunerHomeScreen> createState() => _TunerHomeScreenState();
}

class _TunerHomeScreenState extends State<TunerHomeScreen> {
  final AudioDspEngine _engine = AudioDspEngine();

  PitchData _pitch = PitchData.empty();

  @override
  void initState() {
    super.initState();

    _engine.pitchStream.listen((data) {
      if (!mounted) return;

      setState(() {
        _pitch = data;
      });
    });

    _engine.startSimulator();
  }

  @override
  void dispose() {
    _engine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("KYA Sound Tuner"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              _pitch.noteName,
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "${_pitch.frequency.toStringAsFixed(1)} Hz",
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            TunerMeter(
              cents: _pitch.cents,
            ),

            const SizedBox(height: 20),

            Text(
              _pitch.isLocked ? "LOCKED" : "TUNING...",
              style: TextStyle(
                color: _pitch.isLocked
                    ? Colors.greenAccent
                    : Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
