enum TemperamentType { equal, just, pythagorean }

enum InstrumentMode { guitar, bass, ukulele, chromatic }

class PitchData {
  final String noteName;
  final double frequency;
  final double cents;
  final bool isLocked;

  const PitchData({
    required this.noteName,
    required this.frequency,
    required this.cents,
    required this.isLocked,
  });

  factory PitchData.empty() => const PitchData(
        noteName: '--',
        frequency: 0.0,
        cents: 0.0,
        isLocked: false,
      );
}
