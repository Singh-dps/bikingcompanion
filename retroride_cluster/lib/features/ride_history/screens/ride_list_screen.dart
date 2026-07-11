import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/retro_colors.dart';
import '../../../core/theme/retro_text_styles.dart';

class RideListScreen extends StatelessWidget {
  const RideListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RIDE HISTORY"),
        leading: BackButton(
          color: RetroColors.textPrimary,
          onPressed: () => context.go('/'),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5, // Placeholder count
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text("Ride ${index + 1}", style: RetroTextStyles.sectionHeaders()),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "Dist: 2${index}.4 km | Max SPD: 14${index} km/h",
                  style: RetroTextStyles.labels(),
                ),
              ),
              trailing: const Icon(Icons.chevron_right, color: RetroColors.neonCyan),
              onTap: () {
                context.push('/ride_detail/${index + 1}');
              },
            ),
          );
        },
      ),
    );
  }
}
