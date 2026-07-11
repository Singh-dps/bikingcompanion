import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/gps_service.dart';
import '../../../services/sensor_fusion_service.dart';
import '../../../services/ride_session_service.dart';

final gpsServiceProvider = Provider((ref) => GPSService());
final sensorServiceProvider = Provider((ref) => SensorFusionService());

final rideSessionProvider = StateNotifierProvider<RideSessionService, RideState>((ref) {
  return RideSessionService(
    ref.watch(gpsServiceProvider),
    ref.watch(sensorServiceProvider),
  );
});
