import 'package:flutter/material.dart';

class TunerMeter extends StatelessWidget {
  final double cents;

  const TunerMeter({
    super.key,
    required this.cents,
  });

  @override
  Widget build(BuildContext context) {
    final double offset = (cents * 1.5).clamp(-140.0, 140.0);

    return Container(
      width: 300,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 2,
            color: Colors.white54,
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 100),
            left: 145 + offset,
            child: Container(
              width: 10,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
