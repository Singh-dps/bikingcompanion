import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

class RideDetailScreen extends StatelessWidget {
  final String rideId;

  const RideDetailScreen({super.key, required this.rideId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("RIDE $rideId"),
        leading: BackButton(
          color: RetroColors.textPrimary,
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Map placeholder
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: RetroColors.surfaceLight,
                border: Border.all(color: RetroColors.gridLine),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  "[ ROUTE REPLAY MAP ]",
                  style: RetroTextStyles.labels(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Analytics grid
            Row(
              children: [
                Expanded(child: _buildMetricCard("MAX SPD", "142 km/h")),
                const SizedBox(width: 8),
                Expanded(child: _buildMetricCard("AVG SPD", "98 km/h")),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _buildMetricCard("DISTANCE", "24.3 km")),
                const SizedBox(width: 8),
                Expanded(child: _buildMetricCard("DURATION", "18:42")),
              ],
            ),
            const SizedBox(height: 24),
            
            // Lean performance
            Text("LEAN PERFORMANCE", style: RetroTextStyles.sectionHeaders()),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Max Left: 32°", style: RetroTextStyles.labels(color: RetroColors.neonMagenta)),
                        Text("Max Right: 28°", style: RetroTextStyles.labels(color: RetroColors.neonMagenta)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Visual placeholder
                    Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: RetroColors.background,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Expanded(flex: 32, child: Container(color: RetroColors.neonMagenta)),
                          Expanded(flex: 100 - 32 - 28, child: const SizedBox()),
                          Expanded(flex: 28, child: Container(color: RetroColors.neonCyan)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(label, style: RetroTextStyles.labels()),
            const SizedBox(height: 8),
            Text(
              value, 
              style: RetroTextStyles.body().copyWith(fontWeight: FontWeight.bold)
            ),
          ],
        ),
      ),
    );
  }
}
