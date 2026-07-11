import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

import '../providers/cluster_providers.dart';
import '../widgets/speed_gauge.dart';
import '../widgets/lean_arc_indicator.dart';
import '../widgets/compass_widget.dart';
import '../widgets/telemetry_bar.dart';

class ClusterScreen extends ConsumerWidget {
  const ClusterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideSessionProvider);
    final isRecording = rideState.isRecording;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar Area
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        isRecording ? Icons.gps_fixed : Icons.gps_off, 
                        color: isRecording ? RetroColors.neonGreen : RetroColors.textSecondary, 
                        size: 16
                      ),
                      const SizedBox(width: 8),
                      Text("GPS", style: RetroTextStyles.labels(
                        color: isRecording ? RetroColors.neonGreen : RetroColors.textSecondary
                      )),
                    ],
                  ),
                  CompassWidget(headingDeg: rideState.heading),
                ],
              ),
            ),

            const Spacer(),

            // Speed Gauge
            SpeedGauge(currentSpeed: rideState.speed),

            const SizedBox(height: 32),

            // Lean Indicator
            LeanArcIndicator(angleDeg: rideState.leanAngle),

            const Spacer(),

            // MinMap placeholder for Phase 2
            Container(
              height: 120,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: RetroColors.surfaceLight,
                border: Border.all(color: RetroColors.gridLine),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  "[ MAP UI: GPS Tracking Active ]",
                  style: RetroTextStyles.labels(),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Telemetry Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TelemetryBar(
                maxSpeed: rideState.maxSpeed,
                avgSpeed: rideState.avgSpeed,
                distanceKm: rideState.distanceMeters / 1000.0,
                duration: rideState.duration,
              ),
            ),

            const SizedBox(height: 16),

            // Actions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: isRecording ? RetroColors.neonRed : RetroColors.neonCyan,
                        side: BorderSide(color: isRecording ? RetroColors.neonRed : RetroColors.neonCyan),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        if (isRecording) {
                          ref.read(rideSessionProvider.notifier).stopRide();
                        } else {
                          ref.read(rideSessionProvider.notifier).startRide();
                        }
                      },
                      child: Text(
                        isRecording ? "STOP RIDE" : "START RIDE", 
                        style: RetroTextStyles.labels(
                          color: isRecording ? RetroColors.neonRed : RetroColors.neonCyan
                        )
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: RetroColors.textPrimary,
                        side: BorderSide(color: RetroColors.textSecondary.withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        ref.read(rideSessionProvider.notifier).calibrate();
                      },
                      child: Text(
                        "CALIB", 
                        style: RetroTextStyles.labels(color: RetroColors.textPrimary)
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 1,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: RetroColors.textPrimary,
                        side: BorderSide(color: RetroColors.textSecondary.withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        context.push('/history');
                      },
                      child: Text(
                        "HISTORY", 
                        style: RetroTextStyles.labels(color: RetroColors.textPrimary)
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
