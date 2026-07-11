import 'package:flutter/material.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

class TelemetryBar extends StatelessWidget {
  final double maxSpeed;
  final double avgSpeed;
  final double distanceKm;
  final Duration duration;

  const TelemetryBar({
    super.key,
    required this.maxSpeed,
    required this.avgSpeed,
    required this.distanceKm,
    required this.duration,
  });

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String hours = twoDigits(d.inHours);
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  Widget _buildMetric(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: RetroColors.gridLine),
        ),
        child: Column(
          children: [
            Text(label, style: RetroTextStyles.labels(size: 10)),
            const SizedBox(height: 4),
            Text(
              value,
              style: RetroTextStyles.body(color: RetroColors.textPrimary).copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: RetroColors.surface,
        border: Border.all(color: RetroColors.gridLine),
      ),
      child: Row(
        children: [
          _buildMetric("MAX SPD", maxSpeed.toStringAsFixed(0)),
          _buildMetric("AVG SPD", avgSpeed.toStringAsFixed(0)),
          _buildMetric("DISTANCE", distanceKm.toStringAsFixed(1)),
          _buildMetric("DURATION", _formatDuration(duration)),
        ],
      ),
    );
  }
}
